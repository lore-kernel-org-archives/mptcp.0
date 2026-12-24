Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075398;
	b=nCHE/lAN+s0j2IMtGzpE2tW21nlFBKZfPxwtoVUtx8MH9pYZtGakDpnmGNr0IF6iCl3Y
	 uzwtYU/DSkvvH8GjIrxVMOr/jOvGrEcJZo3MsyQ+m8c/JmZPzW1qcbmr/ece7l16SLrDJ
	 b8MdJ8zicMEe7ZHzH8JmBQfV75U1Gytln+f3ZE9j00fRk4t34uVEXuTizs03EZVvkz5F0
	 bd8hLqGxtyqz9I7U/U95jgBtS96Fx0okf4g7TnatyJpvq9jlCuW4Uv8JHTYllNE/KezeF
	 Tm/CXNgKSPe55jjBw3weBuAUEXQUUQBKqJxMUxpSE/7mKTqbwXCrGmUm0fLFFmPJYYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075398;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Rq6xF0CR7Pn+n8lp1iiCbgqUCI4ayXbjO9OzbpPk8oA=;
	b=D6uvVRZR6xcB5mUEwUZMe2UrCw7KHYpsJeEXOSWnyJfMP7WF5aACV2lwHyTW5GnehHkC
	 uk8uhmIOtCxvL6uJg/q75jMec4N3KO2K5BHXD+6oXYa0igHQ8VvYwdTNC9x01mgztAjqm
	 YSDwmPNU+P3R1YHETNkaX8m0pEnB1lr1g7RxoqkDtWKG1CKtD1F6xxB88qZBEYcl3IuL8
	 D1EB69kSrqeKEcm+XJbHAmZJpnEnvuchhzGgkymyDu+oGjeoEjmyuZ9WnOOejhQ9KXIjv
	 DyBtTVMpk88+HboClBUPPWGsSO0BHC7ScGy2a0idJhnZyG4RstOqbb3GVqwvnWxgk/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtkyEojA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA316606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 01:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtkyEojA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56F441F000DE;
	Thu, 24 Dec 2026 01:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075398;
	bh=Rq6xF0CR7Pn+n8lp1iiCbgqUCI4ayXbjO9OzbpPk8oA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZtkyEojAbx1eysKDzH0SswwZm0qr6njaFmxJHvovVzqaSk7lQhZCcklivLiIkOynO
	 gpvXlkoGDCxZH5ZMuMzxU+c760JLrFyYQJ244v1xWwYyW6rb0vw+C1Jl4n0993ES5y
	 UnkejoMSDXA1Dq8u7RJyo2JpQ1j7p09r6E5AvFJHZGCyOFrnZx1mAiRnxhe1zR1HHs
	 NRDlk3f6VL9awJU0EJg7Kp0ds7dG5GxXThChEpcBkXmi8uBdosabyabzGYOKcuH67p
	 t10GbgAfa/vBeAB/db4i/UlO1k/B7b4PFAk7k9m0zKvqK+5NlK4AwwNawIrXnfZV2A
	 2i/CGAqWfUH9A==
Subject:
 Re: [PATCH mptcp-next v19 7/7] selftests: mptcp: cover msg_zerocopy test
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Thu, 24 Dec 2026 01:23:17 +0000
Message-ID: <179807539793.3131.3903822483485471685@kernel.org>
In-Reply-To: <0ad181d86d0c3dc6a1e594b918af19fe45847c6a.1797932095.git.geliang@kernel.org>
References: <0ad181d86d0c3dc6a1e594b918af19fe45847c6a.1797932095.git.geliang@kernel.org>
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

- [Low] The SG-off sub-round can be skipped without anyone seeing it, and
  the new wrapper still reports a full pass.

--

selftests: mptcp: cover msg_zerocopy test

This adds an mptcp/msg_zerocopy.sh wrapper. It runs ../msg_zerocopy.sh
in TCP and MPTCP modes for IPv4 and IPv6 and records each run as a TAP
result. In expect-all-features mode it exports
MSG_ZEROCOPY_REQUIRE_SG_OFF=1 so the SG off round has to run.

> diff --git a/tools/testing/selftests/net/mptcp/msg_zerocopy.sh b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
> new file mode 100755
> index 0000000000000..3ba6614204962
> --- /dev/null
> +++ b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
> @@ -0,0 +1,40 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +
> +. "$(dirname "${0}")/mptcp_lib.sh"
> +
> +mptcp_lib_check_mptcp
> +mptcp_lib_check_tools ip
> +
> +if mptcp_lib_expect_all_features; then
> +	export MSG_ZEROCOPY_REQUIRE_SG_OFF=1
> +fi

[ ... ]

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

[Severity: Low]
Can this report a full pass when the SG off round never ran?

In ../msg_zerocopy.sh, the SG off block was added earlier in this series
by "selftests: net: msg_zerocopy: add mptcp support". That round is
skipped when ethtool -K fails in either namespace and
MSG_ZEROCOPY_REQUIRE_SG_OFF is not set:

tools/testing/selftests/net/msg_zerocopy.sh:
	if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
	   ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
		echo -e "\nipv${IP} ${TXMODE} sg off\n"
		do_test "-z ${EXTRA_ARGS}"
	elif [[ "${MSG_ZEROCOPY_REQUIRE_SG_OFF:-}" == "1" ]]; then
		echo "FAIL: sg off round (ethtool failed to disable SG)"
		ret=$ksft_fail
	else
		echo "SKIP: sg off round (ethtool failed to disable SG)"
	fi
fi

[[ "$ret" == "0" ]] && echo "OK"

In the skip branch, ret stays 0, so the script prints OK and exits 0.

This wrapper only looks at the exit code. The "${KSFT_PASS}" case then
emits a plain "ok" TAP line with no "# SKIP" marker.

Suppose SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES is unset and ethtool is
not installed. All four runs (tcp and mptcp, IPv4 and IPv6) would then
show up as full passes. The non-SG transmit path would not have run.

Also, the wrapper only checks for ip:

	mptcp_lib_check_tools ip

mptcp_lib_check_tools() has no ethtool case, and ethtool's stderr is sent
to /dev/null. In expect-all mode, a missing ethtool binary would only show
up as "FAIL: sg off round (ethtool failed to disable SG)". It would not be
reported as a missing tool.

Could ethtool be checked up front? And could the SG off skip be made
visible to the wrapper, for example with a distinct exit code or a
separate TAP result?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797932095.git.geliang%40kernel.org
