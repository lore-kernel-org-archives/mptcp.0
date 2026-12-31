Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696989;
	b=G5p9rQ1oxT3TOaDOV00hO72fhQ8wTCtaTYvNcPAceacIr+TSa+8gYK9kUEi1OCUBGJ8D
	 k0Py46xxfE6gqc/kMGnKpqcQvze4p1wm4bYG5L00nb+KDg1nWHWahNJNWcWGAHgVb6HDN
	 ASChBUxSggMUjFCY+Eze0RBW0eQXdNcqOcC2VTq+PqlmcKKsmjPsmQgCQBfDzefdS/Jje
	 Bv35k/nIi+6yeM8COR8V2JFVr0r5Vqk3eLOeyRcs01wn0V/9wOPU4DXgZjejVmDGiWNba
	 GMbrS1smDsMSyLNMEwypdLAuhhd2FLfk0/bQNsLufjTz/zTkbqU4LaZ6EVnrC9BSHgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696989;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0SFgIIo4hsWpyrkJt3pcgkZWvJpo4Ht7RGJW27GqQoY=;
	b=HUR9kEEMBb/0jGObgbHXW4y4+/ZaDpD7jxh0pL8JauWpPvOS3w+3ALNm/4pfVpfuRTUU
	 Mj8nOx8qIewdfB/iNvZE3q4UGWp48UIqnszobZ/KE6Hpg27zJhqdugfjfK+i02tSI+hmw
	 FZ/iPV4lNd1krfCPlZdJg+kmPQNxpN3def7jImx1BUFQzgNbfIZwM9WgKFPolUsGmSJx4
	 jcIXdIKAbS70kbx+8zdqQdPHg8wjvBUI9H1PM7t4FPwhquvtEPFh0SPUPHtqOA2TCPyIW
	 KN6DQ4xe5J2TLvyKuUX9jG+XeF85rfG1pepcLEjkRJbg9xL1BnshDuwjJdjYGnD6/4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eeY3Loa4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF97606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 06:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eeY3Loa4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0A21F000DA;
	Thu, 31 Dec 2026 06:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696989;
	bh=0SFgIIo4hsWpyrkJt3pcgkZWvJpo4Ht7RGJW27GqQoY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eeY3Loa47KHDbWQGDzed68hgLAWuDLYvhXjWL4I+hPdnwKYUDyF6Lquh9KAXBUKEG
	 E4xLqZ4iNw/NCxLLLV/EQ4IfyJrLz+u5H10ZxMRiOemqJI02ADkwyCkmwdHXH1VpzH
	 rH58gXYYHUST2iTCxt9MeCTzanKTpYAoInOlUQGHJHGPhgcZ+Z8ABRftt2zfS2k2gy
	 FmHg03hKfFSo/b2/Htkk64Sj7pKmZRP9HMjKoXjrljqcioW1Wy5y6GuWp7Ho2PAa9J
	 EVGd0+jruhDFmACCwFZU6iBs2LAEWzKbVgP+wDU8B5AD0wDTHalq+tfacK8HW66xTj
	 bXAt3Sj0c2G6w==
Subject: Re: [PATCH mptcp-net v10 07/19] mptcp: pm: userspace: allow
 announcing ID0 addr
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 31 Dec 2026 06:03:09 +0000
Message-ID: <179869698903.3131.4237312871205323991@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-7-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-7-446ff86ebfbd@kernel.org>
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

- [Low] mptcp_pm_nl_announce_doit() accepts an explicit ID0 announcement
  for an address other than the initial one when no ID0 entry is in the…
- [Low] is_init_id0() treats every ID0 entry without a port as the
  initial address, but ANNOUNCE can now create such an entry for another…
- [Low] Allowing ID0 announcements makes 256 distinct announced entries
  possible on one connection (IDs 0 to 255), but…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  announce_addr() in the pm_nl_ctl selftest tool stores the address ID…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_announce_doit() returns success even if the ADD_ADDR was…
- [Low] This problem wasn't introduced by this patch, but userspace_pm.sh
  takes client_addr_id and server_addr_id from ${RANDOM:0:2}, which…

--

mptcp: pm: userspace: allow announcing ID0 addr

This commit lets the userspace PM announce an address with ID0, as the
in-kernel PM can already do when re-announcing the initial address. The ID
has to be set explicitly, and the address cannot have a specific port.

Link: https://datatracker.ietf.org/doc/html/rfc8684#section-3.4.1-13 [1]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 3d3fe88abf146..198d6bddf8ba7 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -246,7 +246,10 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (err < 0)
>  		goto announce_err;
>  
> -	if (addr_val.addr.id == 0) {
> +	/* The ID0 has to be explicitly set, and its entry has no port */
> +	if (addr_val.addr.id == 0 &&
> +	    (addr_val.addr.port ||
> +	     !nla_find_nested(addr, MPTCP_PM_ADDR_ATTR_ID))) {

[Severity: Low]
Is it intended that mptcp_pm_nl_announce_doit() accepts ID0 for an address
other than the initial one, when a peer using the in-kernel PM will not use
it?

If there is no ID0 entry in the local list (after MPTCP_PM_CMD_REMOVE for
ID 0, before the "created" event, or after a failed allocation), nothing
conflicts in mptcp_userspace_pm_append_new_local_addr():

	if (!addr_match && !id_match) {

and the new address is added with ID0.

On the other side, mptcp_pm_add_addr_received() in net/mptcp/pm.c only
echoes such an ADD_ADDR:

	/* - id0 should not have a different address
	...
	} else if ((addr->id == 0 && !mptcp_pm_is_init_remote_addr(msk, addr)) ||
	...
		mptcp_pm_announce_addr(msk, addr, true);
		mptcp_pm_add_addr_send_ack(msk);

The commit message describes these cases and leaves the choice of the IP
address to the userspace daemon. An ADD_ADDR with a non-zero ID is also only
echoed when the peer does not accept it.

Would it be worth mentioning in the commit message that an in-kernel PM peer
echoes the replacement address without using it?

[Severity: Low]
Can is_init_id0() in net/mptcp/pm_userspace.c now match an entry which is
not the initial address?

	return entry->addr.id == 0 && entry->addr.port == 0;

If ID0 is removed, and another IP address is then announced with an explicit
ID0, the new entry satisfies this check. It is then not counted in
local_addr_used, and mptcp_userspace_pm_dump_addr() skips it:

	if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))
		continue;

mptcp_userspace_pm_get_addr() still returns it when ID 0 is requested.

An earlier commit in this series, "mptcp: pm: userspace: don't dump initial
ID0", documents this difference, including for entries "(re-)created by the
userspace daemon".

The comment in mptcp_userspace_pm_delete_local_addr() is not accurate for
such a replacement either:

	/* Linked to the initial subflow: only removed with RM_ADDR */

but it is removed later in the series by "mptcp: pm: userspace: keep addr on
subflow destroy".

Is the omission from the dump still what is wanted when the ID0 entry is for
a different address?

[Severity: Low]
Can this wrap msk->pm.add_addr_signaled? With ID0 allowed here, 256 distinct
entries can be announced on one connection (IDs 0 to 255), but the counter
in struct mptcp_pm_data is a u8:

	u8		add_addr_signaled;

If a daemon announces 255 addresses with IDs 1 to 255, and then the initial
address with an explicit ID0 and no port, this increment in
mptcp_pm_nl_announce_doit() takes the counter from 255 to 0:

	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {
		msk->pm.add_addr_signaled++;

mptcp_diag_fill_info() in net/mptcp/sockopt.c then reports no announced
address in mptcpi_add_addr_signal.

The effect looks limited to this reported value, which becomes correct again
once an address is removed. The increment moves to mptcp_pm_announced_alloc()
later in the series, with "mptcp: pm: count re-announced addr only once", but
the counter is still a u8 without a bound there.

[Severity: Medium]
This is a pre-existing issue, but does announce_addr() in
tools/testing/selftests/net/mptcp/pm_nl_ctl.c send the wrong address ID on
big-endian systems?

The ID is stored in a 32-bit integer, and only its first byte is copied:

	u_int32_t id = UINT_MAX;
	...
	id = atoi(argv[arg]);
	...
	memcpy(RTA_DATA(rta), &id, 1);

On big-endian, this is the most significant byte, so any ID from 1 to 255 is
sent as 0. The kernel then reads it with nla_get_u8() in
mptcp_pm_parse_pm_addr_attr() as an explicit ID0.

Before this patch, such a request was always rejected here with "invalid addr
id".

Could id be declared as u_int8_t, like in the other pm_nl_ctl commands?

[Severity: Low]
This is a pre-existing issue, but can userspace_pm.sh in
tools/testing/selftests/net/mptcp/ pick 0 as an address ID?

	client_addr_id=${RANDOM:0:2}
	server_addr_id=${RANDOM:0:2}

This gives 0 when RANDOM is exactly 0, so 1 time in 32768 for each variable.

test_announce() then expects this announcement to succeed:

	./pm_nl_ctl ann 10.0.2.2 token "$client4_token" id $client_addr_id dev\
	   ns2eth1

but ID0 is already linked to 10.0.1.2, the address of the initial subflow, so
mptcp_userspace_pm_append_new_local_addr() returns -EINVAL.

The same draw already failed before this patch, because ID0 was always
rejected.

>  		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr id");
>  		err = -EINVAL;
>  		goto announce_err;

[ ... ]

[Severity: Medium]
This is a pre-existing issue, but can mptcp_pm_nl_announce_doit() return
success when the ADD_ADDR has not been queued?

Further down in this function:

	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {
		msk->pm.add_addr_signaled++;
		mptcp_pm_announce_addr(msk, &addr_val.addr, false);
		mptcp_pm_addr_send_ack(msk);
	}
	...
	err = 0;

If kmalloc_obj() fails in mptcp_pm_announced_alloc(), the announcement is
skipped, and err is still set to 0.

If MPTCP_ADD_ADDR_SIGNAL is already set because another ADD_ADDR is pending,
mptcp_pm_announce_addr() returns -EINVAL, and this result is ignored.

In the second case, the timer sends the ADD_ADDR later, but only if the
timeout is not 0. In mptcp_pm_announced_alloc():

	timeout = mptcp_adjust_add_addr_timeout(msk);
	if (timeout)
		sk_reset_timer(sk, &add_entry->timer, jiffies + timeout);

With a timeout of 0, no retransmission is scheduled, and the address is not
announced unless the daemon asks for it again.

The notes below the commit message mention this behaviour as "Not new", and
it affects all the other IDs as well. They do not mention the case with a
timeout of 0.

Could an error be returned to the daemon in these cases?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd%40kernel.org
