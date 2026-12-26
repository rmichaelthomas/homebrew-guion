class Guion < Formula
  desc "Programming language with readable syntax, explicit permissions and a built-in package registry"
  homepage "https://rmichaelthomas.github.io/guion/"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.17.0/guion-macos-aarch64.tar.gz"
      sha256 "e835fe252e0e958b78241d54d37929e134e8024f3d5aebccb3f03b879f09b37b"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.17.0/guion-macos-x86_64.tar.gz"
      sha256 "5c2ad5fc9c0d57fb9096d024d327c85d3ee6fd532325f7e60be7fb7bcfbe5abe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.17.0/guion-debian-aarch64.tar.gz"
      sha256 "37e7683d9eac69e32785307aff5820f00de3119febb70f649bad71f1808aaf4d"
    end
    on_intel do
      url "https://github.com/rmichaelthomas/guion/releases/download/v0.17.0/guion-debian-x86_64.tar.gz"
      sha256 "a5a7438b3c97091b313b719235059d1970bd0ed7c5f287ab1dfdaa605762d9eb"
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
