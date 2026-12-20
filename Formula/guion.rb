class Guion < Formula
  desc "Programming language with readable syntax, explicit permissions and a built-in package registry"
  homepage "https://rmichaelthomas.github.io/guion/"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.14.0/guion-macos-aarch64.tar.gz"
      sha256 "41ef64a3bfb457d43c1cf0249ebb47c52ee32e6b67b2bdc3aa6daf34913e79de"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.14.0/guion-macos-x86_64.tar.gz"
      sha256 "592a4cbd88dd86e735715784111ce6c4e921a144ae828fa4850b51e49728be73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.14.0/guion-debian-aarch64.tar.gz"
      sha256 "3ebd26da5ca6f1857c51fcb0d8bd2cb1cd9a84eb6f6d358eda8e786b030286f6"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.14.0/guion-debian-x86_64.tar.gz"
      sha256 "8f23ee470f8456153137a1abe3c3c3d3b59520201199ea32bf205e59c657b58e"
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
