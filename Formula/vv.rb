class Vv < Formula
  desc "toggle virtual environments from the command line"
  homepage "https://github.com/zian-feng/vv"
  url "https://github.com/zian-feng/vv/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "71399eb7e1d909ed2ca8725f42066f52ff3c669851bc1126bd3b6b72c8f76d89"
  license "MIT"

  def install
    (etc/"vv").install "vv.sh"
    (etc/"vv").install "vv.fish"
    bin.install "bin/vv-init"
  end

  def caveats
    <<~EOS
      To finish setup, run:
        vv-init

      Then restart your shell, or source the line printed by vv-init.
    EOS
  end

  test do
    assert_path_exists etc/"vv/vv.sh"
    assert_path_exists etc/"vv/vv.fish"
    assert_path_exists bin/"vv-init"
  end
end
