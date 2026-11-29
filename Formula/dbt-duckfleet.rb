class DbtDuckfleet < Formula
  desc "dbt-core v2 with DuckFleet as a built-in adapter"
  homepage "https://github.com/athvin/dbt"
  version "0.1.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.12/dbt-darwin-aarch64.tar.gz"
      sha256 "456027d02b904998ed75e7e78b67b4723d445b474893a28250e70c561c56a26a"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.12/dbt-darwin-x86_64.tar.gz"
      sha256 "d91f48582ee6005131421d29965aa91aadbd2dca27817cdbb221bc45fb02c4a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.12/dbt-linux-aarch64.tar.gz"
      sha256 "6ff1da2402f03559a33fffd4fa1f519ab15a741082a37c0c7ab3d1dc10afb756"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.12/dbt-linux-x86_64.tar.gz"
      sha256 "dd5215e6a8c9aa514c8c69e0254f46bd5202b25770b8b49e34290ede6a9f0b7c"
    end
  end

  # Installs a `dbt` command: unlink any other dbt (pip, pipx) on PATH first.
  def install
    bin.install "dbt"
  end

  test do
    assert_match "dbt", shell_output("#{bin}/dbt --version")
  end
end
