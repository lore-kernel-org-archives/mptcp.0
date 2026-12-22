Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953631;
	b=PT70auwzvO+1p7oER8OFznWClWGlSMIe+aOiGYkYtbKEM+5wNSyWqyoMj4qHSAeapKXJ
	 qla8fnMsxoxdTqASk2Xet55lIcwjn1E9VvAibB+nz7uJGbu9+lWEeWsOcq0ZKwQTiEbov
	 8xYlAOVUKEEALuz27ZiOk3/M8sv+QEgEdzwAAzxpCBRjBfc4mzqJOzQV504QrAQ30f/RC
	 hY0r9EKKXDNU4Nsv2VgVFPnrJ296VA9Q1dcdqv7vlMRD+zuQxbqjZjFzOUJw9y12NHaPh
	 Nfa63jB2bFM+QaiXmo2IK/txthDJV80ZoNnLsd6e+FpQqG1hvpqD/fZAnQeIGaFD0Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953631;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=K/MLCTUQ9VI4eOeie83/bwidK8xm8J5CgDGmoux9flA=;
	b=Y2CxFuQx5vjRJ2H4XgX+fF285DnbdX0hyGJrdunkpw4+P2uLGlY+uRfFkjfoRY+vvbYk
	 dKcy499nXavF31nqDn/su70x4GzPdECwcQll+zx6ySicVjswE9rZuVCStJfgb5XzLkhMx
	 huGKPgAhAPe4fsAR2UmytfrloytkxTagb0olxW3yMrOtGMSdH5koY2oqQxDkbrqjX4ebH
	 GLf3wO9I9QP76ENDhUm1XtCqfq5oSLxp0VVZZ0uY2OcLczoHWHwu7DYgbeV626hm8VUtW
	 cqPBuPytbmZESrdx55qEBDFODEuEConpiRv3w1YiXsNRMfAexAy7mZXu+rWMurv0pRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdnjpyxS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D517F606A334
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdnjpyxS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E7C81F008B3;
	Tue, 22 Dec 2026 15:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953631;
	bh=K/MLCTUQ9VI4eOeie83/bwidK8xm8J5CgDGmoux9flA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VdnjpyxSGQv9zm1s39qNR9+7hTAlGqUEX0+IsXtMprCoa9koe+Z7921mQU9upLff2
	 xnfFv1WKbT8Cv9DWJlpFv0BUfddLtz9kaN8GxTzAd0KMJBMka109MgepkgHd6eVH6Q
	 /ayd743/tmR6A87CGvpzgzKfI+s+6HPrrUXIvU82ZG1IKbFubr8oKrqIRsMsQMGnH9
	 yDsThesY+7L6B2BiS4T8ZzZxTg/b2D3cNyU9EmvWZjy+q0NDYSg14hdjTe8Jdof+ir
	 OQtMmy0z6KOUxa4gDkaC+rX8nn5jkct6OPSRQbeUjdG+tkzmI8tmMM00Kr1reWhzxs
	 4aupbCTQ2JnQA==
Subject:
 Re: [PATCH mptcp-next v18 7/7] selftests: mptcp: cover msg_zerocopy test
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Tue, 22 Dec 2026 15:33:50 +0000
Message-ID: <179795363089.3131.2220632130846508347@kernel.org>
In-Reply-To: <39c44b04129318466fb56577dba33f188c1a33bd.1797818330.git.tanggeliang@kylinos.cn>
References: <39c44b04129318466fb56577dba33f188c1a33bd.1797818330.git.tanggeliang@kylinos.cn>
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

- [Medium] In tools/testing/selftests/net/mptcp/msg_zerocopy.sh, every
  SKIP returned by ../msg_zerocopy.sh is treated as a missing kernel…

--

selftests: mptcp: cover msg_zerocopy test

This adds an mptcp/msg_zerocopy.sh wrapper. For IPv4 and IPv6 it runs
../msg_zerocopy.sh in TCP mode and then in MPTCP mode, and records each
run as a TAP result. It also builds msg_zerocopy from ../msg_zerocopy.c,
installs the net script via TEST_INCLUDES, and enables CONFIG_DUMMY.

> diff --git a/tools/testing/selftests/net/mptcp/msg_zerocopy.sh b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
> new file mode 100755
> index 0000000000000..06bc4f6eabcd8
> --- /dev/null
> +++ b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
> @@ -0,0 +1,36 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +
> +. "$(dirname "${0}")/mptcp_lib.sh"
> +
> +mptcp_lib_check_mptcp
> +mptcp_lib_check_tools ip
> +
> +cd "$(dirname "${0}")" || exit ${KSFT_FAIL}
> +
> +ret=${KSFT_SKIP}
> +
> +for fam in 4 6; do
> +	for proto in tcp mptcp; do
> +		msg="msg_zerocopy ${proto} IPv${fam}"
> +		rc=0
> +		../msg_zerocopy.sh "${fam}" "${proto}" -t 1 || rc=$?
> +		case "${rc}" in
> +		"${KSFT_PASS}")
> +			mptcp_lib_result_code "${KSFT_PASS}" "${msg}"
> +			[[ "${ret}" == "${KSFT_FAIL}" ]] || ret=${KSFT_PASS}
> +			;;
> +		"${KSFT_SKIP}")
> +			mptcp_lib_fail_if_expected_feature "${msg}"
> +			mptcp_lib_result_code "${KSFT_SKIP}" "${msg}"
> +			;;

[Severity: Medium]
Is every SKIP from ../msg_zerocopy.sh really a missing kernel feature?

In the net script, the "check" probes only run for TXMODE=mptcp. In TCP
mode that leaves one SKIP source: the sg off round. It runs after the
zerocopy rounds have already passed:

tools/testing/selftests/net/msg_zerocopy.sh:
	if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
	   ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
		echo -e "\nipv${IP} ${TXMODE} sg off\n"
		do_test "-z ${EXTRA_ARGS}"
	else
		echo "SKIP: sg off round (ethtool failed to disable SG)"
		[[ "$ret" == "$ksft_pass" ]] && exit "$ksft_skip"
	fi

The wrapper only calls "mptcp_lib_check_tools ip", so ethtool is never
checked. mptcp_lib_check_tools() has no ethtool case either.

Suppose ethtool is missing or fails and
SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES is set. The first run,
"msg_zerocopy tcp IPv4", then goes through
mptcp_lib_fail_if_expected_feature(). That prints "ERROR: missing
feature: msg_zerocopy tcp IPv4" and exits with KSFT_FAIL. None of the
MPTCP runs would start, even though the TCP zerocopy rounds passed.

Without expect-all-features mode, runs whose zerocopy rounds passed,
MPTCP ones included, are still reported as SKIP. The overall result is
then SKIP.

This also differs from mptcp_lib_check_tools(), which reports a missing
tool as a plain KSFT_SKIP without calling
mptcp_lib_fail_if_expected_feature().

Could ethtool be checked up front, or added to mptcp_lib_check_tools()?
mptcp_lib_fail_if_expected_feature() could then be called only for MPTCP
feature skips. Another option is for the net script to report the sg off
round on its own, rather than turning a passed run into a SKIP.

> +		*)
> +			mptcp_lib_result_code "${KSFT_FAIL}" "${msg}"
> +			ret=${KSFT_FAIL}
> +			;;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797818330.git.tanggeliang%40kylinos.cn
