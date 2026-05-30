class Timelog < Formula
  desc "Periodic time logger for Hammerspoon with Jira integration"
  homepage "https://github.com/Jimmy-Tollett/homebrew-timelog"
  url "https://github.com/Jimmy-Tollett/homebrew-timelog/releases/download/v1.0.0/timelog-1.0.0.tar.gz"
  sha256 "5d4e026ed1dcedbebd92d998f8704a5bd27c8c9f0a274a7d201be4ef3ec68544"
  version "1.0.0"
  license "MIT"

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
