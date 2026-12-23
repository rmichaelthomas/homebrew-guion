class Guion < Formula
  desc "Programming language with readable syntax, explicit permissions and a built-in package registry"
  homepage "https://rmichaelthomas.github.io/guion/"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.16.0/guion-macos-aarch64.tar.gz"
      sha256 "03f70ccb053d63eb79056dd58df4812e09f586c36c9ac005fdf11b1301395744"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.16.0/guion-macos-x86_64.tar.gz"
      sha256 "30cde96e98735fac1fdac1fcf3b2f249461d6787cd9a2065d1f4fe68c6a1aa1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.16.0/guion-debian-aarch64.tar.gz"
      sha256 "a4e371c9e8bf1ea3b2fdf9f846157794aa1e9667f99081e739ea2f96fc3617b6"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.16.0/guion-debian-x86_64.tar.gz"
      sha256 "2aff238007a395ef7834af66713418ef33d64ed2734826e3a173b8cd0302f6ae"
    end
  end

  def install
    # The binary finds its standard library at ../share/guion/stdlib, so keep the archive's layout.
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/guion"
  end

  test do
    (testpath/"main.gu").write <<~EOS
      import "std:text"

      fn main() -> Unit:
          print("ok")
    EOS
    assert_equal "ok\n", shell_output("#{bin}/guion run main.gu")
  end
end
