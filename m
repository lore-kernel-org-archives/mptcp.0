Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104678;
	b=ubT2vg8zUTZO4EopHxI5NiSNQtBTpSj6CJDAjC+WwTnNQz049+2OC6fp7KBkrhgTcrJf
	 EeKbnkS4zZKlfRoIGYhAv/91MEb1RuPP5ZeI2QkNhq2K4ygmPOpiRueBg0z6J9UA7PfHa
	 nw9YNgsiPLD/8tgcBDMrEduDtW/7hsHot40GJSweAkpQLdnmeF3pdwGnf1MHjagYqPkyh
	 RArY2KhTgjQDyTo0wTmHRuen/DYhCQBtcyveMg9y5fvbKjiEzRqZsclKsAGaiORlfhE+i
	 9DigHPKgBZQO340q03V1HAnW8x09B6m6GhCZQ4tqy+eLKVpdEiaZm0p3VyagpEOlqsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104678;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TVOakVmOOtBS0rKpNV5r2QUkac/CLQKiA1pW7fOUUJs=;
	b=M0wi0Y/tca2RJfMaoQr2pDaS+HyaXEFqZ1xzFldEij1zKUHdGz1nDhYzwxoK6qfNdlw7
	 JDfn76yAZIydRxzSPVRAAcqY2tQDcu85lA9KlumcuGV+gIzybCotzGBZY0w1uq4Dybbs5
	 vPplIh0LiXYy6ky7sGlosNTJxhLR+59dqHKOgOSrYGzqqysi9fIWMKFofr0co3zwgb19v
	 nJCVMV1kR84jnDnFWh7xUukNP752xq4twAXkBgGkRgs3V824yQAWPk+Puu6guboDNM9Da
	 b41bnNd3q/1G210j/i8GYBwSwaAhy+yTylGpUciSg8lz4KXiu4bsHxuv3RZmfuu6xag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8ZxXBQL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4BF606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 09:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8ZxXBQL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 494FE1F00ACA;
	Thu, 24 Dec 2026 09:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104678;
	bh=TVOakVmOOtBS0rKpNV5r2QUkac/CLQKiA1pW7fOUUJs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=D8ZxXBQLAha5rFCSkrg9Bs6zsTzYIMRD3lmTxU/qrmZVXpW+ZoXRaLzgiq+0nGqjJ
	 yl6EWlOv/NpB56dsrM5Vn+lyI/asfkm6wmTB9bLqK+F0FejnNSV1n0UTFXJhlSry7Y
	 lc/k9U+sSgUh0JBxnIQ8k0Gm8Ue1GrdaPLlwgnB5aBygZ3vKjZQap3dDuSrxBVj3kN
	 ePTubybNQ4FJTac43DpJ9W4IxTf2iFnVUas9JTFRSLyol3V95EVBB00pH1T8kVQbE+
	 1W8vJB7C9JqlEYYWqDuXgKXzp3K5+OrIDQ65n1O+P4yvc9xrBIMYDjunsepTMS1RHI
	 cgwOkBJHX6ueQ==
Subject: Re: [PATCH mptcp-next mptcp-net v8 16/16] selftests: mptcp:
 userspace: clear local address entries
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 09:31:17 +0000
Message-ID: <179810467787.3131.6210696278009032860@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-16-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-16-4fe2ae8655ec@kernel.org>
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

- [Medium] With SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=1, any failure of
  `pm_nl_ctl get` in clear_local_addr()…
- [Low] In tools/testing/selftests/net/mptcp/userspace_pm.sh,
  clear_local_addr() (lines 569-576) does not record a test failure when…

--

selftests: mptcp: userspace: clear local address entries

This commit adds a clear_local_addr() helper to userspace_pm.sh and calls it
after each subflow subtest to remove the local address entry with ID 23, which
the kernel no longer removes when the subflow is destroyed. With older
kernels, the removal is skipped when the entry is already gone, unless all
features are expected.

> diff --git a/tools/testing/selftests/net/mptcp/userspace_pm.sh b/tools/testing/selftests/net/mptcp/userspace_pm.sh
> index 30a809752d1bb..6efc35d81438f 100755
> --- a/tools/testing/selftests/net/mptcp/userspace_pm.sh
> +++ b/tools/testing/selftests/net/mptcp/userspace_pm.sh
> @@ -564,6 +564,17 @@ verify_subflow_events()
>  	check_expected "type" "token" "daddr" "dport" "family" "saddr" "locid" "remid"
>  }
>  
> +# $1: ns ; $2: id ; $3: token
> +# With older kernels, an address was removed with its subflow
> +clear_local_addr()
> +{
> +	ip netns exec "${1}" ./pm_nl_ctl get "${2}" token "${3}" &>/dev/null ||
> +		mptcp_lib_fail_if_expected_feature "addr kept after dsf" ||
> +		return 0

[Severity: Medium]
Can a failing get here end the whole script and lose the TAP results when
SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=1 is set?

clear_local_addr() is not run in a subshell, and the library helper exits:

tools/testing/selftests/net/mptcp/mptcp_lib.sh:mptcp_lib_fail_if_expected_feature() {
	if mptcp_lib_expect_all_features; then
		echo "ERROR: missing feature: ${*}"
		exit ${KSFT_FAIL}
	fi
	...
}

In that case, the end of userspace_pm.sh is not reached, so the subtest
results recorded so far are not printed, and the remaining subtests are not
run:

	mptcp_lib_result_print_all_tap
	exit ${ret}

This would happen if the kernel wrongly removes the entry with its subflow,
which is what this check is meant to catch.

Could it also happen after an unrelated failure? For example, if the csf
command gets a synchronous error from __mptcp_subflow_connect(), the new entry
is deleted, even on a kernel with the new behaviour:

net/mptcp/pm_userspace.c:mptcp_pm_nl_subflow_create_doit() {
	...
	err = __mptcp_subflow_connect(sk, &local, &addr_r);
	if (err) {
		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);

		if (is_new) {
			spin_lock_bh(&msk->pm.lock);
			mptcp_userspace_pm_delete_local_addr(msk, &entry);
			spin_unlock_bh(&msk->pm.lock);
		}
	}
	...
}

The failure already recorded by verify_subflow_events() would then be missing
from the TAP output, and the script would stop with "missing feature: addr
kept after dsf", while the netlink error from get is sent to /dev/null. The
same applies if the connection is gone and the token is no longer valid.

The equivalent helper in mptcp_join.sh, userspace_pm_has_addr(), records a
failure and returns instead:

	if mptcp_lib_expect_all_features; then
		print_check "addr ${2} kept after rm_sf"
		fail_test "addr not found"
	fi
	return 1

Would it make sense to do something similar here, with print_test and
test_fail?

> +
> +	ip netns exec "${1}" ./pm_nl_ctl rem id "${2}" token "${3}"
> +}

[Severity: Low]
Should a failure of this rem command be recorded with test_fail()?

If get succeeds but rem then gets a netlink error, do_nl_req() in pm_nl_ctl.c
makes the tool exit with status 1:

	if (err)
		error(1, 0, "bailing out due to netlink error[s]");

clear_local_addr() returns that status, but none of its callers in
test_subflows() and test_subflows_v4_v6_mix() checks it. The script doesn't
use errexit, and it exits with ret, which is only set by test_fail().

Some failed removals would be noticed indirectly, when a later ann or csf
conflicts with the stale entry. Others would not, for example the last one in
test_subflows_v4_v6_mix(), as the client6 connection is not used after that:

	clear_local_addr "$ns2" 23 "$client6_token"
	sleep 0.5

The same goes for the call at the end of test_subflows(), where nothing
checked later depends on the removal.

Can the script then exit with 0 after a failed MPTCP_PM_CMD_REMOVE, even with
SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=1, with only the error printed by
pm_nl_ctl on stderr?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec%40kernel.org
