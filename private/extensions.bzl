"""Internal module extensions."""

load("@bazel_skylib//lib:modules.bzl", "modules")
load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
load("//private:repos.bzl", "bazel_features_repos")

# TODO(https://github.com/bazelbuild/bazel-skylib/pull/641): Drop this ignore
# when the selected Skylib release types modules.as_extension.
version_extension = modules.as_extension(bazel_features_repos)  # ty: ignore[non-static-type]

def _sty_stubs_impl(_module_ctx):
    # type: (module_ctx) -> None
    # Bazel 7.1 requires this older stub package.
    http_archive(
        name = "bazel_tools_stubs",
        integrity = "sha256-Di3Cuqfw3Amt/k9MFn5WKe128eboG4LZIL0pfYkpjjU=",
        strip_prefix = "sty-c6fd17ce572ff4ea6bd781d03ab7d1c593a118fe/crates/starpls_bazel/data/bazel_tools",
        urls = ["https://github.com/tamird/sty/archive/c6fd17ce572ff4ea6bd781d03ab7d1c593a118fe.tar.gz"],
    )

# Register the analyzer-only archive lazily, including on Bazel 6.
sty_stubs = module_extension(implementation = _sty_stubs_impl)
