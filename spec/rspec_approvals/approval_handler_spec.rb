require 'spec_helper'
require 'tmpdir'

describe ApprovalHandler do
  let(:directory) { Dir.mktmpdir }
  let(:approval) { File.join directory, 'approval' }

  after { FileUtils.remove_entry directory }

  describe '#run' do
    context 'when the approval file does not exist' do
      it 'only asks the user to Approve or Reject' do
        allow($stdin).to receive(:getch).and_return 'r'

        expect { subject.run '', 'actual', approval }
          .to output(/^actual$.*^a\) Approve \(and save\)\nr\) Reject \(and fail test\)\n\nPlease Choose:/m).to_stdout
      end

      context 'when the user answers Approve' do
        before { allow($stdin).to receive(:getch).and_return 'a' }

        it 'writes actual result to approval and returns true' do
          supress_output do
            expect(subject.run '', 'actual', approval).to be true
          end
          expect(File.read approval).to eq 'actual'
        end

        context 'when the approval folders do not exist' do
          let(:approval) { File.join directory, 'some/deep/path' }

          it 'creates them and writes the approval' do
            supress_output { subject.run '', 'actual', approval }
            expect(File.read approval).to eq 'actual'
          end
        end
      end

      context 'when the user answers Reject' do
        before { allow($stdin).to receive(:getch).and_return 'r' }

        it 'does not write to approval and returns false' do
          supress_output do
            expect(subject.run '', 'actual', approval).to be false
          end
          expect(File).not_to exist approval
        end
      end

      context 'when the prompt returns an unexpected response' do
        before do
          allow(Prompt).to receive(:select).and_return :no_such_response
        end

        it 'acts as Reject' do
          supress_output do
            expect(subject.run '', 'actual', approval).to be false
          end
          expect(File).not_to exist approval
        end
      end

      context 'when auto_approve is configured to true' do
        before { RSpec.configuration.auto_approve = true }
        after  { RSpec.configuration.auto_approve = false }

        it 'does not prompt the user for approval' do
          expect($stdin).not_to receive(:getch)
          supress_output do
            expect(subject.run '', 'actual', approval).to be true
          end
          expect(File.read approval).to eq 'actual'
        end
      end
    end

    context 'when the approval file exists' do
      before { File.write approval, 'expected output' }

      context 'when the user answers Show Actual' do
        before { allow($stdin).to receive(:getch).and_return '1', 'a' }

        it 'shows the actual output' do
          expect { subject.run 'expected output', 'actual output', approval }
            .to output(/^actual output$/).to_stdout
        end
      end

      context 'when the user answers Show Expected' do
        before { allow($stdin).to receive(:getch).and_return '2', 'a' }

        it 'shows the expected approval' do
          expect { subject.run 'expected output', 'actual output', approval }
            .to output(/^expected output$/).to_stdout
        end
      end

      context 'when the user answers Show Diff' do
        before { allow($stdin).to receive(:getch).and_return '3', 'a' }

        it 'shows the diff' do
          expect { subject.run 'expected output', 'actual output', approval }
            .to output(/-expected output.*\+actual output.*-expected output.*\+actual output/m).to_stdout
        end
      end
    end
  end
end
