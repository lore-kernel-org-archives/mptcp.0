Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682728;
	b=zimtoK4A3qSuNUAx64tJZAgrC7+YUcob18RMplDBG+Jh6acXLqKq+8Xy0DznBRE9tX2W
	 9ymaybPTe2e/Jm1UGYolT4m0GdVo63RDidsffyrvt8FpEqxSMUoAFsmCgRPb8zoWPYvMZ
	 3h/fEAn2tbPUgSsczTa2ff43FQ1X+aawzS8M/iFBJVmbFnm9d5FrNovne1CeMah55NJiv
	 yF3B1dBc6osc64Fz1JLZ6mFHGqDfB4r+YNKzp4BR/fnawFxHDPHmpPzlSsJYOvLznWD3b
	 yQM2n/XQWbuWKvj5zX0I4lQQQ3lXqiAwJ/mwyIcFcmPxjlcSVgP6inrmTMY0QtQutjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682728;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9SWC5ye/wj/czxw1QJVsjfsOzN04V4Q5uTLpjT9ew7o=;
	b=sMkbaq7RDPgKIa9VDM1r4+JZG0MW9IY5kwfqRJwllu4nZaoHsgQdb5J/RrViV7/IR1/N
	 tYNAm40r5Ljk9pdY3qmT0xuQMViq5ZVawBQgWlu6lvUwXX3J1ZoCksp0UyWaa7ei+T9C2
	 CwD281yEpP5uRcofoIrr1Ssb0XsEgOfASoxXCydwJlq3OeqslT9MXQJ+shDs4cXOaCuA1
	 MQY0rmytKS6+OLZXsmdwa3/yBstdwH19WM5F1XT4A0eKIenHP0k1bfUhACB5FVtl9PSVL
	 PVYR6xPdgKQu7oowVqYbp29KUMa6sk+LCCQxk/ZAl3827r8mLcIxl+shfqYyTfUjykA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKzTh7F1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507ED606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 02:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKzTh7F1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACAFE1F000DB;
	Thu, 31 Dec 2026 02:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682728;
	bh=9SWC5ye/wj/czxw1QJVsjfsOzN04V4Q5uTLpjT9ew7o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VKzTh7F1JF2ny8C73OQU2xRdJRSj1cH8YbIP/5/MyRMOkFP1TiNEzdSBTDwctSU4A
	 NVBxiNIXAwGqR/8yByLl6IN9vF8eWQbMTdDevcLYoNoIfiQ1kT1QwOTSfBF1+O9RQA
	 FN0Wuk3EGzX4YR2lVqd4oYve7U4M/N5v8iY3lJIsN16XUyOB46W2cA08G1o/ZlS6fJ
	 jwQxHXXZuo1wsTfmZ1wkyHkP2g65JERT55z3CNr+P9UsaaN9KvGB5AukUSOpRvNqQG
	 8/7PbF6K1RUsAIqcl6OBsKNvjxwfcuBiSLcOzBOVKg6STzYBR88WBUs80xrUGX8rfT
	 VsAE8LeQXdYdw==
Subject: Re: [PATCH mptcp-next v8 6/9] selftests: mptcp: join: adapt to MPJ
 rejected earlier
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Thu, 31 Dec 2026 02:05:27 +0000
Message-ID: <179868272726.3131.7170040114573630673@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-6-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-6-97918e12732b@kernel.org>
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

- [Low] In chk_join_nr()
  (tools/testing/selftests/net/mptcp/mptcp_join.sh:1627-1632), when…
- [Low] chk_join_nr()
  (tools/testing/selftests/net/mptcp/mptcp_join.sh:1677-1684) still…
- [Low] This patch converts all five join_syn_rej=1 users in
  tools/testing/selftests/net/mptcp/mptcp_join.sh to join_disallowed=1.

--

selftests: mptcp: join: adapt to MPJ rejected earlier

This patch adapts the MPTCP join selftests to MP_JOIN requests being rejected
when the SYN is received, tracked with the new MPJoinDisallowed counter. It
adds a join_disallowed parameter to chk_join_nr(), and still tolerates late
rejections (MPJoinRejected) on older kernels or when the racy early check is
missed.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 8ba3b00bf1e4c..f4a1182c7e7a6 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -1613,14 +1615,32 @@ chk_join_nr()
>  	fi
>  
>  	with_cookie=$(ip netns exec $ns2 sysctl -n net.ipv4.tcp_syncookies)
> +
> +	# Racy early reject with accepted joins: if missed, rejected after the
> +	# SYN+ACK, as on old kernels without this counter, except with cookies.
> +	if [ "${disallowed}" -gt 0 ]; then
> +		count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")
> +		if [ -z "${count}" ]; then
> +			syn_rej=$((syn_rej + disallowed))
> +			[ "${with_cookie}" = 2 ] ||
> +				syn_ack_nr=$((syn_ack_nr + disallowed))
> +		elif [ "${ack_nr}" -gt 0 ] &&
> +		     [ "${count}" -lt "${disallowed}" ]; then
> +			syn_rej=$((syn_rej + disallowed - count))
> +			syn_ack_nr=$((syn_ack_nr + disallowed - count))
> +			disallowed=${count}
> +		fi
> +	fi

[Severity: Low]
Can this fallback in chk_join_nr() hide a broken early reject?

When ack_nr > 0 and MPJoinDisallowed is lower than expected, the expected
values are rewritten from the observed counter, so a count of 0 is accepted
without any message.

Two subtests always qualify for this tolerance, because they both use:

	join_disallowed=1 \
		chk_join_nr 2 1 1

These are "multiple subflows, limited by server" in subflows_tests() and
"subflows limited by server w cookies" in syncookies_tests().

If the early check stopped firing once the limit is reached, the second join
would get a SYN+ACK and be refused later, in subflow_syn_recv_sock() or
mptcp_finish_join(). The counters would then be:

	MPJoinSynAckRx=2, MPJoinAckRx=1, MPJoinRejected=1, MPJoinDisallowed=0

This matches the rewritten expectations exactly, and both subtests would still
pass.

The three subtests strictly requiring MPJoinDisallowed=1 have ack_nr=0 and
don't use SYN cookies, so the cookies subtest is the only one expecting a
rejected join with cookies.

The tolerance is deliberate, as explained in the commit message, but would it
make sense to print an info line when the fallback is used, or to add a SYN
cookies subtest with a server limit of 0?

[ ... ]

> @@ -1701,6 +1721,13 @@ chk_join_nr()
>  		fail_test "got $count JOIN[s] no id found expected $no_id_found"
>  	fi
>  
> +	count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")
> +	if [ -n "$count" ] && [ "$count" != "$disallowed" ]; then
> +		rc=${KSFT_FAIL}
> +		print_check "join disallowed"
> +		fail_test "got $count JOIN[s] disallowed expected $disallowed"
> +	fi
> +

[Severity: Low]
With this new check for joins rejected at SYN time, should the label of the
existing MPJoinRejected check in chk_join_nr() be updated too?

A mismatch on that counter is still reported as a SYN rejection:

	count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinRejected")
	...
		print_check "syn rejected"
		fail_test "got $count JOIN[s] syn rejected expected $syn_rej"

while net/mptcp/mib.h now has:

	MPTCP_MIB_JOINREJECTED,		/* JOIN rejected after the SYN/ACK */
	...
	MPTCP_MIB_MPJOINDISALLOWED,	/* JOIN rejected at SYN time: not-fully-established msk or PM */

On a kernel with MPJoinDisallowed, a "syn rejected" failure would point to the
SYN-time reject, although the mismatching counter is the late one. The pass or
fail result is not affected.

[ ... ]

> @@ -2180,8 +2207,8 @@ subflows_tests()
>  		pm_nl_set_limits $ns2 0 1
>  		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
>  		run_tests $ns1 $ns2 10.0.1.1
> -		join_syn_rej=1 \
> -			chk_join_nr 1 1 0
> +		join_disallowed=1 \
> +			chk_join_nr 1 0 0
>  	fi

[Severity: Low]
Is there still a subtest deterministically covering the late MP_JOIN
rejection after this conversion?

All five join_syn_rej=1 users in mptcp_join.sh are switched to
join_disallowed=1. The parameter is still read by chk_join_nr(), but no caller
sets it any more:

	local syn_rej=${join_syn_rej:-0}

On kernels with MPJoinDisallowed, a non-zero MPJoinRejected is then only
expected through the racy fallback in chk_join_nr().

The late checks in subflow_syn_recv_sock() and mptcp_finish_join() are still
the authoritative ones, for example:

net/mptcp/protocol.c:mptcp_finish_join() {
	...
	if (!mptcp_pm_allow_new_subflow(msk)) {
		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_JOINREJECTED);
		goto err_prohibited;
	}
	...
}

This path also seems reachable without a race. mptcp_pm_nl_set_limits_doit()
only updates the per-netns limits and leaves pm.accept_subflow untouched on
live connections. After the limit is lowered, the early check can still pass,
and mptcp_pm_allow_new_subflow() then refuses the join.

Could a subtest lowering the ns1 limit before a further join, using
join_syn_rej=1, restore this coverage?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-reset-mpj-early-v8-0-97918e12732b%40kernel.org
