# typed: false
# frozen_string_literal: true

class Pace < Formula
  desc "Visual countdown timer for the terminal"
  homepage "https://github.com/swartzrock/pace-timer"
  version "0.3.1"
  license "ISC"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/swartzrock/pace-timer/releases/download/0.3.1/pace-aarch64-apple-darwin.tar.gz"
    sha256 "914a73c3fed315940fa41987ffa60990a119dc2b8dfd269e86afe5693bf31be3"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/swartzrock/pace-timer/releases/download/0.3.1/pace-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7058c37f40f3d100b9aac7ad7c960cbc9be7d4dda9cc436fb5b596b1578876e8"
  else
    url "https://github.com/swartzrock/pace-timer/archive/refs/tags/0.3.1.tar.gz"
    sha256 "f6f7614c8ed21f0973f5569d56750933e746379d217801a81f1c37c0cf491710"

    depends_on "rust" => :build
  end

  def install
    if File.exist?("Cargo.toml")
      system "cargo", "install", *std_cargo_args
    else
      bin.install "pace"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pace --version")
  end
end
