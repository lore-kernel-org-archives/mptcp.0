Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943381;
	b=dK2oIOx2bQquBDPkzMEdBYHaY9laIfDmFhpyvW6r51SULUI3K5yDmokjJjMb/iPWZLUx
	 n1KbWikSXnRl1PjcdjkhiVdLboIjfWNdufqX95DkVHwc0aO7uj4BwtqptsQTrZJ2/418l
	 UESSuD3RREm0LHCfc9GdPV1DcqHD7qSMdSN6g0EwgWGwFDnZ0tmtmHeen34VrCj+9Ro2G
	 InVI71ZaKqneKRcqS186c0xrU8BXOPiW7hQSmPo7I4ymuL6p3F7ognnBhBanYslT+zrq0
	 mygtif6GJPzte35D/NdLinElcMql8N2xYZiofnsYEcicCAnFHKuX2x9yCqgPer65xAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943381;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8fA6SomgyP+3aw1jXkX/7sU3Q6QscKu1nXG9EOa5nz8=;
	b=mWTbF4FuGzRwi7oWqvQHh0PBUtSWSP1v3Wr6TNrzpk7G0MmSYYWIUV+lfb9jWI5F1x4l
	 yOQcrdXIO0hUzMDORpAoJfiCz/7aFej6vrHBVr9N5l28X1yxVi1FSkxK9WlOx5SSOesGK
	 Qqzu71gPWXiSdXVmwwN0iyJYeMZeyDfCVSlbsSbX5LFKytwcQIS8bAmDFbTddb7bjzWH+
	 JiOM/YNGsoYOG7nofIrr1XZfeMXkhyC9f6AIuOyWEFKET6mzNJ4KYCG45N4ukJ3Ow6qfB
	 td600Mfb4eYeWnyiua4q8yfs1MHFuk4PY79kdg+Dk0Nhngpq2uhgRxY8F8+9lpSbHqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN8VXKxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6586606A32E
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 22:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN8VXKxW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98CC51F00A10;
	Thu, 10 Dec 2026 22:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943380;
	bh=8fA6SomgyP+3aw1jXkX/7sU3Q6QscKu1nXG9EOa5nz8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PN8VXKxWaLQDIhkbF5fy22uvGKWsMkXXSPRmf4rBi3ATg0FP+lbR8kkpUVSRFh4Me
	 7eahGe6MbvU6ClOZH7FrbJ4TTTG7BzU73LyAgce2e4Ctfo8ncKeLxc6jdINqWoa0o2
	 ea7OjFHpLxNLDYI1kvMA1J7rVCyapqakDsaj331fDf7/RtImSJAeOAA/daVYo3lOD1
	 eQ/8e8XrvI8erqlXSo+Ll0iK4V5E2UYf0BImDTdIeo78NgAddXleia4bI0K13cpHEZ
	 vJ63XGPTFL6Vc4R2fl1Xx4WCAe01X97D+oj7250iOe470yPnToaEvVuSRRz0LbWoQB
	 Vqn/EqMA0XaQQ==
Subject:
 Re: [PATCH mptcp-next v14 09/11] selftests: mptcp: cover msg_zerocopy test
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Thu, 10 Dec 2026 22:56:20 +0000
Message-ID: <179694338016.3145.6703333735882996935@kernel.org>
In-Reply-To: <5efd96dfcb6ff3b18d86ece89233c63b0895c8bd.1796808587.git.tanggeliang@kylinos.cn>
References: <5efd96dfcb6ff3b18d86ece89233c63b0895c8bd.1796808587.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message says that with
  SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES set, "a regression can not…
- [Low] The commit author is 'Geliang Tang <geliang@kernel.org>', but the
  only Signed-off-by is 'Geliang Tang <tanggeliang@kylinos.cn>'.

--

selftests: mptcp: cover msg_zerocopy test

This adds an MPTCP selftest wrapper. It runs ../msg_zerocopy.sh in TCP
and MPTCP modes for IPv4 and IPv6 and reports each run as TAP output.
A KSFT_SKIP from the net script becomes a failure when
SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES is set. The Makefile, config and
.gitignore are updated to build and install the needed files.

> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author is Geliang Tang <geliang@kernel.org>
and the only Signed-off-by uses tanggeliang@kylinos.cn. checkpatch
reports this as FROM_SIGN_OFF_MISMATCH.

Two later patches in the series, "mptcp: drop redundant wakeup after
errqueue splice" and "mptcp: forward ICMP errors to the msk error
queue", use a matching geliang@kernel.org sign-off.

Could the From: or the Signed-off-by here be changed so they match?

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
> +

[ ... ]

> +for fam in 4 6; do
> +	for proto in tcp mptcp; do
> +		rc=0
> +		../msg_zerocopy.sh "${fam}" "${proto}" -t 1 || rc=$?
> +		case "${rc}" in
> +		"${KSFT_PASS}")
> +			mptcp_lib_result_code "${KSFT_PASS}" "msg_zerocopy ${proto} IPv${fam}"
> +			[[ "${ret}" == "${KSFT_FAIL}" ]] || ret=${KSFT_PASS}
> +			;;
> +		"${KSFT_SKIP}")
> +			mptcp_lib_fail_if_expected_feature "MPTCP MSG_ZEROCOPY IPv${fam}"
> +			mptcp_lib_result_code "${KSFT_SKIP}" "msg_zerocopy ${proto} IPv${fam}"
> +			;;

[Severity: Low]
The commit message says that with SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES
set, "a regression can not pass silently". Does that also hold for the
SG-off round added by the previous patch?

In tools/testing/selftests/net/msg_zerocopy.sh, that round runs only if
ethtool succeeds in both namespaces. If ethtool fails, ret is not
changed:

    if [[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]]; then
        if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
           ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
            echo -e "\nipv${IP} ${TXMODE} sg off\n"
            do_test "-z ${EXTRA_ARGS}"
        else
            echo "SKIP: sg off round (ethtool failed to disable SG)"
        fi
    fi

    [[ "$ret" == "0" ]] && echo "OK"

The ethtool call is inside an if condition, so set -e does not fire, and
the script exits 0.

On a host without a working ethtool, the wrapper then takes the
"${KSFT_PASS}" branch. It reports ok for "msg_zerocopy mptcp IPv4" and
"msg_zerocopy mptcp IPv6", even with EXPECT_ALL_FEATURES=1. The SG-off
round covers the non-NETIF_F_SG path from "mptcp: add MSG_ZEROCOPY
support", so that coverage is lost while the test still passes.

The wrapper only checks for ip with mptcp_lib_check_tools(). That
helper has no ethtool case, so passing ethtool would hit its
unsupported tool internal error.

Would this need a new ethtool case in mptcp_lib.sh, or a direct ethtool
check in the wrapper?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796808587.git.tanggeliang%40kylinos.cn
