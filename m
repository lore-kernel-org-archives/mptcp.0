Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249026;
	b=fJ6s8pHT+AhCmlETdtdxchzUgOjhDheaj0KX7fAS/gFjFM5ejD/txaV4+vwZj8ARnLX8
	 l2f6yCenTqXoYcGGFYDLv60V9k8V6uyrRbsY6CpQ8fCj3lUn/gkRVfxdFrlWFKo9sk4vZ
	 3gaBV7i0RgO/74n6f48sWn7r5/NCYoUfO1JTn1F63SGQYbggfBonU6RIW1t2aA4wDtoTc
	 +HJym587QhUPMIhmzO0SeO9+j7Jw6lxQvrKW1jgj2Kb6udEMDSXcyg1cbi2677gYUCpjB
	 wyQLCwb7SlPyhz2mAt09uc1//1g8QbakPid++/vNmbyqhFbGfxhVfHe5c5LTHgPBhcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249026;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6rhrLkbf0TOmWq0o52xclbK8v0vK++YId2B1e9z5O68=;
	b=I4X1TtWiFDS7CCArxf8BUFCP2uBuUATZknE7gYVbjEO3Y1l+12pdbXVqOA6S22S2xr/p
	 XJn5tNUEc82dX69+JBf0CKa1keyxFoXkghXmxG00cYHldTJcGJGEblhUfJHMwBM5Ne/Gq
	 lUoquUc98KVvNroa/BrHxlCBC4kB+eCSepcR2jB46eUxpd9+ofzG7my3H2Zq0cC2qlBwZ
	 OBCoq0Q9N3CtnwIVlSPkZT2VIOUciEcof/qBFWfZcHxscMqIt+te8mO2g+u4CDwdtWYvX
	 HDLBML+6Va5B9rkPqP+r/Ax3Ai8SZDs9IjG4a2bfzI/RZf0N4+wRtBoS1IjNFIYl4Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBJHZGwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBA0606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBJHZGwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 493E21F000D9;
	Sat, 26 Dec 2026 01:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249026;
	bh=6rhrLkbf0TOmWq0o52xclbK8v0vK++YId2B1e9z5O68=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cBJHZGwTd0Yt3Krgec0ink84asb74RGBZwbfi/oW1WgL4YR00n7SuqqL/rCZLwf93
	 E+NwSiUouFtEn5DU0pOSgikueHvmQDESZZAnJ5iUCnWhxOCy2nt/0+hC6Dxv1bkWSq
	 JNujUVOi79sukk8YgIEtLj6fl4zAm+znPa9Dow4yfRe0VQut+i4GfIv9XtQDhnPLXu
	 X4mjUl65orHGR/VIkFFoFr2698ol4yhUdlsB0V+rstoh2jaMcG6mm0xLUYyFnRdYX4
	 wHNSVx+UTv4p1ci0BRug/z2cP8/nH6fvrlqFmHEnpz0bDoqswVAtKc3Ul8A8yA+jTl
	 QuvW2TOmnnFUw==
Subject: Re: [PATCH mptcp-net v9 07/19] mptcp: pm: userspace: allow announcing
 ID0 addr
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:05 +0000
Message-ID: <179824902587.3131.18431117879909085018@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-7-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-7-b2d3d2611e5b@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 (2) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Two different local addresses can share ID0 on the same
  connection.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  announce_addr() in the pm_nl_ctl selftest helper stores the address ID…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_announce_doit() returns success when…
- [Low] This problem wasn't introduced by this patch, but userspace_pm.sh
  picks the client and server address IDs with ${RANDOM:0:2}, which can…

--

mptcp: pm: userspace: allow announcing ID0 addr

This commit lets the userspace path manager announce an address with ID0,
like the in-kernel path manager does when the initial address is re-announced
after having been deleted. The ID has to be explicitly set, and no port can be
given with it. Once the initial ID0 entry has been removed, the daemon can
reuse this ID with the same address or with another one.

Link: https://datatracker.ietf.org/doc/html/rfc8684#section-3.4.1-13

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index e9b945f3d8574..3fd0eb96e2018 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -247,7 +247,10 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (err < 0)
>  		goto announce_err;
>  
> -	if (addr_val.addr.id == 0) {
> +	/* The ID0 has to be explicitly set, and its entry has no port */
> +	if (addr_val.addr.id == 0 &&
> +	    (addr_val.addr.port ||
> +	     !nla_find_nested(addr, MPTCP_PM_ADDR_ATTR_ID))) {

[Severity: Medium]
Can two different local addresses end up sharing ID0 on the same connection
with this new check in mptcp_pm_nl_announce_doit()?

The commit message leaves the choice of the replacement address to the
daemon, but it looks like the kernel can then assign ID0 to a second address
by itself. With A being the initial address, and B another one:

  - The daemon removes ID0: the entry for A is unlinked.

  - The daemon announces B with an explicit ID0 and no port: nothing matches
    in the list, so (B, ID0) is added.

  - The peer sends an MP_JOIN to A.

For this last step, A is not found in the list, and this fallback is used:

net/mptcp/pm_userspace.c:mptcp_pm_userspace_get_local_id() {
	...
	/* Initial address used again after having been removed: same ID */
	mptcp_local_address((struct sock_common *)msk, &msk_local);
	if (mptcp_addresses_equal(&msk_local, &skc->addr, false)) {
		mptcp_pm_userspace_add_id0(msk, (struct sock *)msk);
		return 0;
	}
	...
}

mptcp_userspace_pm_append_new_local_addr() returns -EINVAL here, because the
ID matches (B, ID0) but the address doesn't. This error is ignored by
mptcp_pm_userspace_add_id0():

	/* Errors are fine: already added by the daemon, or no memory */
	mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);

ID0 is then returned for A, and sent to the peer in the MP_JOIN SYN/ACK:

subflow_token_join_request()
  mptcp_pm_get_local_id()
    mptcp_pm_userspace_get_local_id()   <- returns 0 for A

mptcp_synack_options()
  opts->join_id = subflow_req->local_id;

A has no entry in the list, so it cannot be managed on its own. If the daemon
later removes ID0 to withdraw B, wouldn't the peer also close the subflow
using A? mptcp_pm_rm_addr_or_subflow() only looks at the remote ID:

	if (rm_type == MPTCP_MIB_RMADDR && remote_id != rm_id)
		continue;

A similar state could already be reached with a subflow created with ID0, but
this patch adds the announce path, and explicitly allows the replacement.

Should mptcp_pm_userspace_get_local_id() only return 0 when the ID0 entry was
really added back or still matches A, and allocate another ID otherwise?

>  		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr id");
>  		err = -EINVAL;
>  		goto announce_err;

[Severity: Medium]
This isn't a bug introduced by this patch, but further down in
mptcp_pm_nl_announce_doit(), is it expected to report a success when the
announcement entry cannot be allocated?

In mptcp_pm_announced_alloc(), a failed atomic allocation returns false before
the entry is added and its retransmission timer is armed:

	add_entry = kmalloc_obj(*add_entry, GFP_ATOMIC);
	if (!add_entry)
		return false;

The caller then skips mptcp_pm_announce_addr() and mptcp_pm_addr_send_ack(),
but still sets err to 0. No ADD_ADDR is queued, and the daemon is not told
about it.

The notes below the commit message already mention this case as not being new.
Could an error be returned to the daemon when this allocation fails, maybe in
a separate patch?

[Severity: Medium]
This is a pre-existing issue, but does announce_addr() in
tools/testing/selftests/net/mptcp/pm_nl_ctl.c send the wrong ID on big-endian
systems?

The ID is stored in a 32-bit integer, and only its first byte is copied to the
u8 attribute:

	u_int32_t id = UINT_MAX;
	...
	id = atoi(argv[arg]);
	...
	memcpy(RTA_DATA(rta), &id, 1);

On big-endian, this is the most significant byte, so any ID from 1 to 255 is
sent as 0. mptcp_pm_nl_announce_doit() then handles an explicit ID0 instead of
the requested ID.

Could a u_int8_t be used here, like in the other helpers of this file sending
an ID?

[Severity: Low]
This is also a pre-existing issue, but can the random IDs picked in
tools/testing/selftests/net/mptcp/userspace_pm.sh be 0?

	client_addr_id=${RANDOM:0:2}
	server_addr_id=${RANDOM:0:2}

This happens when RANDOM is exactly 0, so very rarely. In this case,
test_announce() announces an additional address with ID0 and expects a
success, e.g.:

	./pm_nl_ctl ann 10.0.2.2 token "$client4_token" id $client_addr_id dev\
	   ns2eth1

But ID0 is linked to the initial address, 10.0.1.2 here, so
mptcp_userspace_pm_append_new_local_addr() rejects it: the ID matches, but not
the address. The announcement was also rejected with this ID before this
patch.

Would it make sense to exclude 0 when picking these IDs?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
