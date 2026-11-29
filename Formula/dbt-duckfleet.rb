class DbtDuckfleet < Formula
  desc "dbt-core v2 with DuckFleet as a built-in adapter"
  homepage "https://github.com/athvin/dbt"
  version "0.1.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.16/dbt-darwin-aarch64.tar.gz"
      sha256 "732e3bb2b860298630956aec7924c9279785885ad8f0b7ddd90832a552161b6a"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.16/dbt-darwin-x86_64.tar.gz"
      sha256 "edc0fd7ad0c51b984753f98b5a8509df767d2cd5cece8c6053d691cbc906171e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.16/dbt-linux-aarch64.tar.gz"
      sha256 "78b2d80df75b9a40ae580640970202531cd190f35166b40426ed544948e1ff4c"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.16/dbt-linux-x86_64.tar.gz"
      sha256 "5c890452f2eccda310e02c51c6d7a926136f38168b2368cf6aea635b530021d4"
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
