class Timelog < Formula
  desc "Periodic time logger for Hammerspoon with Jira integration"
  homepage "https://github.com/Jimmy-Tollett/homebrew-timelog"
  url "https://github.com/Jimmy-Tollett/homebrew-timelog/releases/download/v0.0.0/placeholder.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  version "0.0.0"
  license "MIT"

  depends_on cask: "hammerspoon"

  def install
    (share/"timelog").install Dir["core", "sources", "ui", "reporters", "init.lua"]
    bin.install "timelog-setup"
  end

  def caveats
    <<~EOS
      Run the setup wizard to install the Hammerspoon script:
        timelog-setup
    EOS
  end
end
