Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104675;
	b=CeIeSktjiuFpZCA/KSO2hzzgw8iYjpsOwyFasqe8ID4DDDKQwaP8nLyeWSQzNwab0Ojz
	 5K9MHgvabz8YP90HxxwhDfqCRg3Ral0Rj831cJeX6vt6UgO7w6htJwLlpn4NXvUJREWzC
	 wRKVUUAMw0/rUsaitUwRhJ8odiptp2vXj93mhadkbirPvMtMsR6mkvA2vlEz2kENg0xqZ
	 CedWbLkbgChDG1vg/9c6OLws/ugQD0gb+KUE2tmNyNAU1AK3Pt7dI6mwdKQAR1u3vvTJB
	 /CCLHfde1TvtGtG5vnA28vIQqqVf+1KAjpPGIJV7bCpL1NWWBuklOcZs3G3GAnrwBUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104675;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UvQ46b88ZWx0rllv8Wv2LI3ZuBVq8GF9jzpAjYvJ1s8=;
	b=eCJ5KJem9xVxbgR5ylmIuYNjTq3XRrMnMpMVSOqPxC+lN+++N7rp4OKFuPLx3tMLG9sW
	 Txw9dTkyVW2idqTbS42zFDES1R/P2dqLYmiYtHfq/j7epA02uJrFLUrPDZO4q/en8HcjR
	 JTSwMIpBGE+M4KV5CictLd2H4DmDYXo9qh4fa3lcKKC5aqYksvYDn0V8WfjoyNXBC6KAk
	 sO2Qb6bVrv9HG8PZ4ioG8wiyMA3EGYC3sD/8VEp5+gPBhyzr5fCSXp7EwiHXLs7leFvOM
	 tqST93GtZGYcRhRMB3GmCOjzMG/RRwxp/M3WGhAwQ94SZ50ezSHUOzyNFnLG+PnPEtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FlTx3fXt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9534606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 09:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FlTx3fXt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 151CA1F008B0;
	Thu, 24 Dec 2026 09:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104675;
	bh=UvQ46b88ZWx0rllv8Wv2LI3ZuBVq8GF9jzpAjYvJ1s8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FlTx3fXtvl+SjiN+IVG7KlvK1MQTJwqsDfaMznP83LgljjcnTzasomo+cwB8ATxqo
	 s/svldS5JG0qFUFhQA6Hg8zT2PwMMIYvUnMTv7Dvs7M+ARkVSHslbjlZczC+agHxl2
	 a/WTcO0adD5Yqi7nDf5O6+A02B7M21tm7SwFyzm6XVRV/w/blJTDPd3QaUFJ9TsP/b
	 S/jYI2FUapAEsDtWNf6XL/6M8kjpu44fByyah3z1v1DvIUK7tkjzI9ZRdok7f66wCM
	 Frt9pJiudyiR/WzRlSAECVcE40DakoDmCjSQAWXoKVdLAt3cx6nqYTj6ll6351XUZN
	 HVpz9TEgwZAzw==
Subject: Re: [PATCH mptcp-next mptcp-net v8 12/16] selftests: mptcp: join:
 check userspace PM local addr
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 09:31:14 +0000
Message-ID: <179810467464.3131.13361795904505726645@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-12-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-12-4fe2ae8655ec@kernel.org>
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

- [Low] The commit message says the two subtests are extended "to
  validate the two previous commits", but one of the new checks…
- [Low] In the "userspace pm create destroy subflow" subtest of
  userspace_tests() (mptcp_join.sh), the new error-path checks never…
- [Low] The new `chk_mptcp_info local_addr_used 0 local_addr_used 0`
  check (userspace_tests(), mptcp_join.sh:4175) is the only…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the new
  `userspace_pm_chk_dump_addr "${ns2}" "" "after error"` check…

--

selftests: mptcp: join: check userspace PM local addr

This commit extends two userspace PM subtests in mptcp_join.sh. The first one
now checks that local_addr_used is back to 0 once all addresses have been
removed. The second one checks that a failed subflow creation keeps an already
known local address entry, and removes a newly added one.

> Extend two existing subtests to validate the two previous commits:
>
> - "userspace pm add & remove address": the local_addr_used counter
>   should be back to 0 once all the addresses have been removed.

[ ... ]

> Without them, these subtests fail with:
>
>   mptcp_info local_addr_used=0:0      [FAIL] got 1:0 local_addr_used:local_addr_used expected 0:0

[Severity: Low]
This isn't a bug in the code, but is "the two previous commits" accurate here?

The two commits right before this one are:

  mptcp: pm: count re-announced addr only once
  mptcp: pm: userspace: keep known addr on connect error

The new local_addr_used check in userspace_tests(), and the "got 1:0" failure
quoted above, seem to validate an earlier commit instead:

  mptcp: pm: userspace: decrement local_addr_used when remove

Nothing in this patch appears to exercise "count re-announced addr only once".
That issue needs the same address to be announced twice and then removed, but
the "userspace pm add & remove address" subtest announces 10.0.2.1 and
10.0.3.1 once each, and only checks add_addr_signal before the removals:

	chk_mptcp_info add_addr_signal 2 add_addr_accepted 2

Could the message name the validated commits by title? Alternatively, could a
re-announce, a removal and then an add_addr_signal 0 check be added to cover
the missing case?

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index ea1cf45f3682f..375e495d0ab00 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -4172,6 +4172,7 @@ userspace_tests()
>  		chk_rm_nr 1 1 invert
>  		chk_mptcp_info subflows 0 subflows 0
>  		chk_subflows_total 1 1
> +		chk_mptcp_info local_addr_used 0 local_addr_used 0

[Severity: Low]
Can this check pass when local_addr_used is not reported at all?

This is the only local_addr_used check in mptcp_join.sh, and it only expects
0. chk_mptcp_info() turns a missing value into 0:

	# 'ss' only display active connections and counters that are not 0.
	[ -z "$cnt1" ] && cnt1=0
	[ -z "$cnt2" ] && cnt2=0

The result would then be the same if ss doesn't print this field, or if the
kernel never increments the counter in
mptcp_userspace_pm_append_new_local_addr().

Earlier in this subtest, IDs 10 and 20 are both in the ns1 list when
add_addr_signal 2 is checked. Would it make sense to add this check there,
before the removals?

	chk_mptcp_info local_addr_used 2 local_addr_used 0

Similarly, should local_addr_used be checked after the creation errors in the
"userspace pm create destroy subflow" subtest? The error path adds and then
deletes an entry there, which modifies this counter, but only the subflows
counters are checked.

>  		kill_events_pids
>  		mptcp_lib_kill_group_wait $tests_pid
>  	fi
> @@ -4193,6 +4194,8 @@ userspace_tests()
>  		userspace_pm_chk_dump_addr "${ns2}" \
>  			"id 20 flags subflow 10.0.3.2" \
>  			"subflow"
> +		# check this address is not affected by errors at creation time
> +		userspace_pm_add_sf $ns2 10.0.3.2 20 224.0.0.1 2>/dev/null

[Severity: Low]
Should the result of this command be checked?

The exit status is ignored and stderr is discarded, so the test doesn't verify
that the intended error path has been reached.

mptcp_pm_nl_subflow_create_doit() has several exits before the call to
__mptcp_subflow_connect(), for example on an invalid token, an address parsing
error, a family mismatch or an address/ID mismatch. None of them modify the
existing ID 20 entry.

If the request was rejected by one of them, the ID 20 check just below would
still pass, without exercising this part:

	if (is_new) {
		spin_lock_bh(&msk->pm.lock);
		mptcp_userspace_pm_delete_local_addr(msk, &entry);
		spin_unlock_bh(&msk->pm.lock);
	}

The new "after error" dump check further down looks similar: if the 10.0.12.2
request is rejected before mptcp_userspace_pm_append_new_local_addr() adds an
entry, the list is empty anyway.

The intended path does seem to be reached with the current code, so this is
only about keeping the coverage over time.

Could the test fail on an unexpected success, as done in the "id 0 subflow
from another IP" check?

	if userspace_pm_add_sf $ns2 10.0.3.2 0 2>/dev/null; then
		fail_test "unexpected success"

The exit status alone doesn't distinguish an early rejection from the intended
failure. Would it be possible to also check that these counters have
increased?

  MPTcpExtMPJoinSynTxConnectErr for the 224.0.0.1 case
  MPTcpExtMPJoinSynTxBindErr for the 10.0.12.2 case

>  		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
>  		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
>  		userspace_pm_chk_dump_addr "${ns2}" \
> @@ -4203,6 +4206,7 @@ userspace_tests()
>  		chk_subflows_total 1 1
>  		# check counters are not affected by errors at creation time
>  		userspace_pm_add_sf $ns2 10.0.12.2 10 2>/dev/null
> +		userspace_pm_chk_dump_addr "${ns2}" "" "after error"

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but can this check
tell an empty address list from a failed dump?

In pm_nl_ctl.c, do_nl_req() and print_addrs() both stop at NLMSG_DONE without
reading the error code it carries:

	if (nh->nlmsg_type == NLMSG_DONE)
		break;

When mptcp_userspace_pm_dump_addr() returns -EINVAL, for example with an
invalid token or if the userspace PM is not selected, netlink_dump_done()
places this error in the NLMSG_DONE payload.

The dump command then prints nothing on stdout and exits with 0, which is what
this new check expects.

The chk_subflows_total check that follows should catch the case where the
connection is gone, so a false pass of the whole subtest looks unlikely.

Could do_nl_req() read the error code from NLMSG_DONE, and exit with an error
when it is negative?

>  		chk_mptcp_info subflows 0 subflows 0
>  		chk_subflows_total 1 1
>  		kill_events_pids

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec%40kernel.org
