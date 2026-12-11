Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022611;
	b=KRcOoO7LGGeYMegQjorcKAd0vCsPsPxEOJUkR7YdLhkCGetR4wwKaPQc2u9desvhhxq7
	 dbvvV8Oj31Zzsw8leW+6HeMXD/EUlohu+NeLEeqSDVRWpyltiDEdit3Tm7624kXmPAbFK
	 Cjuflyc2c3JnmaKFQ351HZP29FhbCl+LLxxN4ycY3wR8DGqrbVbDyosdDGdFRddXErvbb
	 yLYBls1WEK26K1xrvzZlpNoXoirdqaUtqvxLqo1wcIDwEd5goZ2/GGwZuilLfKMN7uye/
	 RjDlh6+3cxt5ZukASwUWGGUi9AWrqep4cHFEVZJGttF5LmaST1pHgqHMue/UUL85AuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022611;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u2BQH9JMzSfs2v2DrwdtZkUe3xJtNTzCkb1AGs5TZvQ=;
	b=PAaKgWPX4TrF300CG1E9UQuxd+IdazvgwHp6jTOhwFnEkcJXJ68Pa4R6ADyv4Ge+w1rS
	 edvo2LRsLphkivZK9yzN8ErQyEEhxZZVqNR1HKM8OEvJwQrbLieRRm1kvaRZSCsIKevrU
	 ecqvhqNXE2ohEEX96Q0y+/SOFSAtvNJFpbhh+kqxBsG7BgttCo5PCz8yFHJyxqyYfpIPH
	 ENU5rmxafw+ZPmWt8Nzl+/zQ1hL37HqyuV9BwkEu+X0AV/XyqWyoBTiuuNzKxBQBw2h6Y
	 IYnFNnogS2et2yJtQ077ZFsKr78i3/NgMg9Y6XzfHgKxdS/gIU9vmv8k4tgt9epgqHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSQfsCMm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39657606A325
	for <mptcp@lists.linux.dev>; Fri, 11 Dec 2026 20:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSQfsCMm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF3E61F0156A;
	Fri, 11 Dec 2026 20:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022611;
	bh=u2BQH9JMzSfs2v2DrwdtZkUe3xJtNTzCkb1AGs5TZvQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iSQfsCMmhQCDdrIEYnu+FXSw+mejRuAgRmu9AP7dDQveJGEuUiu9DY9HoCOa9GRoZ
	 5i/8Kg/gKatRz1mHhctqblB2SIILpBJtSnxbVlL+CGQcAXb0PucPW8NKZO6Nd8WeDg
	 auQCL047EeYLgnniV3IW/SNMY96taabRX48/60SA3K5iMPAIPcmSbfb29+Hy1UFOJS
	 yOuKvBAXGbvKl7dJtQpAPcFmfNsEZWIirAnXaGfyC6jFMLpD1SkhwfBdSuOpFj4jUK
	 PDT0ffi8LI+g2sweXnnePIourbnfdqREixOuP9gpO+VHFFd1Ahpehqoe54Fz3BGjIW
	 kCccc4hNq4plw==
Subject:
 Re: [PATCH mptcp-next v16 07/12] selftests: mptcp: cover msg_zerocopy test
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 11 Dec 2026 20:56:50 +0000
Message-ID: <179702261045.3145.10487203145550442387@kernel.org>
In-Reply-To: <72a357d0b405f4c49289c6febb466360f0c927c8.1796884991.git.tanggeliang@kylinos.cn>
References: <72a357d0b405f4c49289c6febb466360f0c927c8.1796884991.git.tanggeliang@kylinos.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new wrapper
  tools/testing/selftests/net/mptcp/msg_zerocopy.sh reports…
- [Low] The wrapper's pass/fail mapping cannot see the net script's
  internal skip of the 'sg off' round.

--

selftests: mptcp: cover msg_zerocopy test

This adds a wrapper under selftests/net/mptcp that runs
../msg_zerocopy.sh in tcp and mptcp modes for IPv4 and IPv6. Each run is
reported as a TAP result through mptcp_lib_result_code. The Makefile now
builds msg_zerocopy from ../msg_zerocopy.c and installs the net script.

> diff --git a/tools/testing/selftests/net/mptcp/msg_zerocopy.sh b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
> new file mode 100755
> index 0000000000000..6ed81993c00bc
> --- /dev/null
> +++ b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
> @@ -0,0 +1,35 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +
> +. "$(dirname "${0}")/mptcp_lib.sh"
> +
> +mptcp_lib_check_mptcp
> +mptcp_lib_check_tools ip

[Severity: Low]
Can the wrapper see when the net script skips the "sg off" round?

The tail of tools/testing/selftests/net/msg_zerocopy.sh does this:

    if [[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]]; then
        if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
           ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
            ...
            do_test "-z ${EXTRA_ARGS}"
        else
            echo "SKIP: sg off round (ethtool failed to disable SG)"
        fi
    fi

If ethtool is not installed, or fails in either namespace, ret is left
alone and the script exits 0.

The wrapper only checks for ip, and it treats only rc == KSFT_SKIP as a
skip. So this case gets recorded as a plain "ok" for
"msg_zerocopy mptcp IPv<fam>", with no "# SKIP" marker. That holds even
when SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=1 is set.

Coverage of the non-SG MPTCP zerocopy path can therefore drop out while
the TAP output still reads as a full pass. Should ethtool be checked
here, or should the partial skip be reported some other way?

> +
> +cd "$(dirname "${0}")" || exit ${KSFT_FAIL}
> +
> +ret=${KSFT_SKIP}
> +
> +for fam in 4 6; do
> +	for proto in tcp mptcp; do
> +		rc=0
> +		../msg_zerocopy.sh "${fam}" "${proto}" -t 1 || rc=$?
> +		case "${rc}" in
> +		"${KSFT_PASS}")
> +			mptcp_lib_result_code "${KSFT_PASS}" "msg_zerocopy ${proto} IPv${fam}"

[Severity: Medium]
Would this PASS for the mptcp runs catch a regression where MPTCP zerocopy
completions stop arriving?

For TXMODE tcp and mptcp, do_test() in ../msg_zerocopy.sh runs only the
tx-rx case with "-Z 0". It then returns before the tx-only case, which is
the only one that runs with "-Z 1":

    ip netns exec "${NS1}" "${BIN}" ... "${TXMODE}" -Z 0 || ret=1
    wait

    # next test is unconnected tx to dummy0, cannot exercise with tcp/mptcp
    [[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]] && return

In msg_zerocopy.c, the ee_code check that sets exitcode only runs on
notifications that actually arrive. When notifications are missing,
do_recv_remaining_completions() just prints a message and leaves exitcode
at 0:

    if (completions < expected_completions)
        fprintf(stderr, "missing notifications: %lu < %lu\n",
            completions, expected_completions);

The background receiver is reaped by a bare "wait", which returns 0 no
matter how the receiver exited.

So if the MPTCP sendmsg path accepts MSG_ZEROCOPY but never queues
errqueue completions, or silently does a plain copy, the sender still
exits 0. The net script then exits 0 and this wrapper records
"msg_zerocopy mptcp IPv<fam>" as ok.

Could the sender treat missing notifications as an error, or could the
receiver's exit status be checked, so this test can catch that kind of
regression?

> +			[[ "${ret}" == "${KSFT_FAIL}" ]] || ret=${KSFT_PASS}
> +			;;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796884991.git.tanggeliang%40kylinos.cn
