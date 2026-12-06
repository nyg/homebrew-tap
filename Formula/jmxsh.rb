class Jmxsh < Formula
  desc "Command-line JMX client for monitoring and managing Java applications"
  homepage "https://github.com/nyg/jmxsh"
  url "https://github.com/nyg/jmxsh/releases/download/v1.5.3/jmxsh-1.5.3.jar"
  sha256 "835e9c6072f38ade28e4aeb05d7bbc577b7f86daa0ca2ff881f696f79e1ccc0e"
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/nyg/homebrew-tap/releases/download/jmxsh-1.5.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "a1eb48d037cec431fe8e93eb959777f06bb6c9b71679fc6d8c28437fde59548c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d33f4db66942acc309146b62a8cbe66439e16629bfb161d70425867ed866b2d4"
  end

  depends_on "openjdk@25"

  def install
    libexec.install "jmxsh-#{version}.jar"
    bin.write_jar_script libexec/"jmxsh-#{version}.jar", "jmxsh"
  end

  test do
    assert_match "jmxsh #{version}", shell_output("#{bin}/jmxsh --version")
  end
end
