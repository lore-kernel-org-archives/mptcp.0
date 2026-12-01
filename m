Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156052;
	b=Lp2gEk1ZjBRRjhVG9Sw5xAAC6YGORvupCpb4I+3Qk/0jrfkg8I+50Btfn/HKCaKFr8Fv
	 bJZEmPe/ntQIaX5GXuMRWDgtR7FBn3k/YnxUYXr5JlcLvpBxPnqZdJyhOz0yNDQj9tf+f
	 VUUwVeJovt+rUVy+UtgFFizearZEvdiK8MX+Ng0Ohc3PQi1MRvJR5MZkNDUEpibPXz56U
	 HgHQC8pulI76sahY3108WrCVAPIlp4HsD2deWmrPNCNokVLPTzgdRQBnCuv2hTaEduRA6
	 s9QuieVzPYBO2yGlPXdFZL+u+VEps7zR2RCa2kFLKNZLo/kFZfjmk90uf8eSaiFvh5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156052;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yWJrpvUa5FUCjgO7996y5s7ukJocGjDt1uCso1JaXgI=;
	b=eSH4fZPkf5ITIZS179ndRDSg/3L/0AuvrY6iZAJ65S3+T8TrVkzSfjXUORKhlRrbyEqG
	 77xsBKG4smM4R94dYIZHGU91TlimwPSR+auOf2Da0rvjFZikRoHxTsenvVA2G9/9HVLuR
	 CLFH5I7SxS6kqjNdvv9mhXB8LnTD39NURmEIQh+FshRhABaBSwpMxiCUbOdOMC8kdN6kl
	 ag03pWjCAEoqJNIWRHR3KB9sfXEiEI6O4+53a+/kEvEZgs+6sjLx3hgXwGMPCq1wyJePd
	 yh45vWtr3HdETX5MMXS/xS0IxtZMe1r6TXkGcFZ2xyb/UiXajT7/feayOuhVj3WDxfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIFqelky;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A08606A689
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 20:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIFqelky
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6561F0092F;
	Tue,  1 Dec 2026 20:14:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156052;
	bh=yWJrpvUa5FUCjgO7996y5s7ukJocGjDt1uCso1JaXgI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QIFqelkyfZ8Z/oVR4UXv8yOKj0Fh2EcmYR4GEvZUJMjKmE6Cgwd5zl+egknH/6Jzk
	 H0uNMbqGTymmkgzxtzWX+xsP6W5kb6mgbuPSynBWmdWOnpKAvJK7tNwIbCpSYNWjaE
	 sRbSZ9BNIj70/80nfeTdHJ3Lx3yAUD3H9j1VhiHmHHmQdS1vmHZwmBPPgeD1Eprc4t
	 4vf/ubQrDTJV2GuL7mYZwHFrjb3dgporQIFErOgPB93qhxQbvHeYwFg+wi8xPebNM1
	 MEVUPsMJvkGKJYvNRujRr11WvdIIn/uOG+jTIy/R43myt8GbDcq10VaT3j5ZSI7ioe
	 ZrT3Y5alLJOzg==
Subject: Re: [PATCH mptcp-next v12 6/7] selftests: net: msg_zerocopy: add
 MPTCP support
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, tanggeliang@kylinos.cn, kuba@kernel.org
Date: Tue, 01 Dec 2026 20:14:11 +0000
Message-ID: <179615605145.3143.5025436139832986685@kernel.org>
In-Reply-To: <cfec87fb7c8aae18dbc27fe952bca9d988722cb7.1796019473.git.tanggeliang@kylinos.cn>
References: <cfec87fb7c8aae18dbc27fe952bca9d988722cb7.1796019473.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In `tools/testing/selftests/net/msg_zerocopy.sh`, the default
  run (no arguments, lines 35-45) only runs the MPTCP tests if two…

--

selftests: net: msg_zerocopy: add MPTCP support

This adds an "mptcp" test mode to msg_zerocopy, so the zerocopy send path
also runs over IPPROTO_MPTCP sockets. It also adds a "check" mode that
probes whether MPTCP sockets, and SO_ZEROCOPY on them, are available.
msg_zerocopy.sh now runs the IPv4 and IPv6 MPTCP tests by default and
skips them when the probe fails.

> diff --git a/tools/testing/selftests/net/msg_zerocopy.c b/tools/testing/selftests/net/msg_zerocopy.c
> index 1d5d3c4e7e872..8c7567c79198b 100644
> --- a/tools/testing/selftests/net/msg_zerocopy.c
> +++ b/tools/testing/selftests/net/msg_zerocopy.c

[ ... ]

> @@ -798,6 +803,24 @@ static void parse_opts(int argc, char **argv)
>  		usage(argv[0]);
>  }
>  
> +static void check_mptcp_support(int family, bool zerocopy)
> +{
> +	int fd = socket(family, SOCK_STREAM, IPPROTO_MPTCP);
> +	int val = 1;
> +
> +	if (fd == -1)
> +		exit(1);
> +	if (zerocopy) {
> +		if (setsockopt(fd, SOL_SOCKET, SO_ZEROCOPY,
> +			       &val, sizeof(val))) {
> +			close(fd);
> +			exit(1);
> +		}
> +	}
> +	close(fd);
> +	exit(0);
> +}
> +

[ ... ]

> diff --git a/tools/testing/selftests/net/msg_zerocopy.sh b/tools/testing/selftests/net/msg_zerocopy.sh
> index 28178a38a4e7b..1dd471e3781b7 100755
> --- a/tools/testing/selftests/net/msg_zerocopy.sh
> +++ b/tools/testing/selftests/net/msg_zerocopy.sh
> @@ -32,13 +32,25 @@ if [[ "$#" -eq "0" ]]; then
>  	$0 4 udp -t 1 || ret=1
>  	$0 6 udp -t 1 || ret=1
>  
> +	if ${BIN} -4 -t 1 check && ${BIN} -4 -t 1 -z check; then
> +		$0 4 mptcp -t 1 || ret=1
> +	else
> +		echo "SKIP: MPTCP IPv4 tests (not supported)"
> +	fi
> +
> +	if ${BIN} -6 -t 1 check && ${BIN} -6 -t 1 -z check; then
> +		$0 6 mptcp -t 1 || ret=1
> +	else
> +		echo "SKIP: MPTCP IPv6 tests (not supported)"
> +	fi
> +
>  	[[ "$ret" == "0" ]] && echo "OK. All tests passed"
>  	exit $ret
>  fi

[Severity: Medium]
Can this hide a regression in the very feature the test is meant to cover?

check_mptcp_support() exits 1 if either socket(..., IPPROTO_MPTCP) or
setsockopt(SO_ZEROCOPY) fails. The script then only prints the SKIP
message. It leaves ret at 0, prints "OK. All tests passed" and exits 0.
There is no KSFT_SKIP or failure status.

This series adds SO_ZEROCOPY support for MPTCP sockets in "mptcp: handle
SO_ZEROCOPY in setsockopt". Suppose that handling regresses, for example
by returning -EOPNOTSUPP again. The MPTCP cases would then be skipped
quietly and the run would still pass.

tools/testing/selftests/net/config sets CONFIG_MPTCP=y. On a kernel built
for selftests, a failed probe is therefore more likely a regression than
missing support.

The wrapper added later in the series by "selftests: mptcp: cover
msg_zerocopy test" does not appear to change this:

tools/testing/selftests/net/mptcp/msg_zerocopy.sh:
    mptcp_lib_check_mptcp

    exec "$(dirname "${0}")/../msg_zerocopy.sh" "$@"

mptcp_lib_check_mptcp() only checks that /proc/sys/net/mptcp/enabled
exists. The wrapper runs the net script with no arguments, so it takes
this same path.

The internal SKIP also bypasses SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES
and mptcp_lib_fail_if_expected_feature(). Those exist to turn
missing-feature skips into failures in MPTCP CI.

The probes also run in the caller's network namespace. All the real tx/rx
runs happen inside NS1/NS2, and net.mptcp.enabled is a per-netns setting:

net/mptcp/protocol.c:mptcp_init_sock() {
    ...
	if (!mptcp_is_enabled(net))
		return -ENOPROTOOPT;
    ...
}

mptcp_pernet_set_defaults() enables MPTCP in new namespaces. If MPTCP is
disabled in the caller's namespace, the tests are skipped even though
they would work in NS1/NS2.

Every failure prints the same "not supported" message: socket creation
failing, IPv6 being unavailable, or SO_ZEROCOPY being rejected. The
reason for a skip is not visible.

Could the probe run inside the test namespaces, after they are set up? And
should a failed -z probe, after the plain check has passed, count as a
failure instead of a silent skip?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796019473.git.tanggeliang%40kylinos.cn
