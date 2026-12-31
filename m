Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696991;
	b=3F8XYPWZn6xfqiikVPAmTiIea7f6pl4tjqrIPLvLS6SN/jpTVBylVTsb4NWPIPevrADt
	 6V83mx1nJmtSv2l6YFN33glOdZYLbwEYKbR+JdXIWkrKclyEW2kB12QXsndaPiJHbRoKX
	 EX0ATFXmDCXek68+JPpfGOah85+MJvA+wZVpCrOIKeSQzz4p/SgMqO+7jzcWqzXMyyMwX
	 9I1qCB2mt6noE+/Y2dOBNgqEaLFcUINkVUty+LOLfF/PBOPSAHiHJj1y2hXtSkQaWHEFX
	 1u4iBuRRqjBBfNpnbWMzN2IAQf7MnMJGhNCGCXNOWLapyj4q45SMZnBrnfhFe5nKWqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696991;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8S/anIvXt/TPFl3IHVqS21D90C3wlf/pfRpkaPm8qvA=;
	b=fMgBgyQFfXP9SjnVGLBIYYzWa6CqUMZlZmDX5CnV8kVCi4obJ2ZJvLE7zB5QkZ/IDYtP
	 CA27/ux4xw0TXFugzGdlHQIcI52JN2lQBszD0q2JNQvxwl3v2UNyY39D9ckt4RwHhtlR8
	 KYIAosq0o59S0+Ztqxb0xJM20oBB3UOoZCrKnpcJ0gNaxC85cPHFME4ZUh+EVRHXIfBdG
	 qkiesChZXtkx0leQWT57i2YlOmmwWTQ3WBdfOH5mFvTT0VZu+c5aaVz6P2/vRl4CBf6yJ
	 nk8Kouw4U0HUt2QanTUl8lDCbsIOrQZ8CB97WFN6UIahAv08G2bbyNf97tnJQgZ3XhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsG5SrSb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E916F606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 06:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsG5SrSb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531601F000E7;
	Thu, 31 Dec 2026 06:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696990;
	bh=8S/anIvXt/TPFl3IHVqS21D90C3wlf/pfRpkaPm8qvA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RsG5SrSb6+fKeirEIuP0YXBSQoybXJKOqJ8tXcIuIcLOLnaX5QWLArZ4dgFBlz0uv
	 WXFq33XNKn7x4oBpcjuVdvN8DltOxZc/iIfKUoCGvYXVCBW020HxH9rJIaQ9aC5VV4
	 atroUDUgGeaZFeXF3aM0azShNSx1pO9BNrE/KhGzLCJR2RXDILCAkTlDgCr/ZsQ9H4
	 EbPp/P2cCdh7FH7/Y00givk0J5iTAdJGC4+SUuk7iopZiCozqsHqQgkNy9xUdQNmbK
	 +QR5ZwZtq+ox0GBDffhEXJSjNYa9s+o+ApdJwbHqgARfSz8+FIRrMOGC557FWPXTvj
	 zzIj8qUCgS0Dw==
Subject: Re: [PATCH mptcp-next mptcp-net v10 08/19] mptcp: pm: kernel: use
 announced ID for initial addr:port
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 31 Dec 2026 06:03:09 +0000
Message-ID: <179869698993.3131.6428745248953016605@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-8-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-8-446ff86ebfbd@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (2) · Low: 2 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] With the userspace PM, subflow_check_req() in
  net/mptcp/subflow.c looks up the announced ID but discards it, on the…
- [Low] The concern says the commit message's backport note is wrong
  about which stable versions use mptcp_pm_sport_in_anno_list() and…
- [Low] No in-tree selftest covers the behaviour this patch fixes.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but an MP_JOIN
  to an alternate port is rejected when it arrives through a listener…
- [Medium] This problem wasn't introduced by this patch, but the ACK-time
  announcement check in subflow_syn_recv_sock() is not atomic with…
- [Low] This problem wasn't introduced by this patch, but the local ID
  used for an MP_JOIN is chosen at SYN time in subflow_check_req() and…

--

mptcp: pm: kernel: use announced ID for initial addr:port

When the initial address is also announced with another port, an MP_JOIN to
that port was answered with ID 0 instead of the announced ID, so a later
RM_ADDR did not close the subflow. This patch makes the announced port check
return the announced ID, and uses it for the request with the in-kernel PM.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 0352a7ea8960f..25e185b7de2dd 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -270,14 +270,20 @@ static int subflow_check_req(struct request_sock *req,
>  		}
>  
>  		if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
> +			int local_id;
> +
>  			pr_debug("syn inet_sport=%d %d\n",
>  				 ntohs(inet_sk(sk_listener)->inet_sport),
>  				 ntohs(inet_sk((struct sock *)subflow_req->msk)->inet_sport));
> -			if (!mptcp_pm_announced_has_ssk(subflow_req->msk, sk_listener)) {
> +			local_id = mptcp_pm_announced_get_id(subflow_req->msk, sk_listener);
> +			if (local_id < 0) {
>  				SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MISMATCHPORTSYNRX);
>  				subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
>  				return -EPERM;
>  			}

[Severity: Medium]
This is a pre-existing issue, but can a valid MP_JOIN be rejected here when
the listener is bound to a wildcard address?

subflow_check_req() passes sk_listener, and mptcp_pm_announced_get_id() in
net/mptcp/pm.c builds the lookup key from that socket:

	mptcp_local_address((struct sock_common *)ssk, &saddr);

For example, a userspace PM announces A:Q, the MPTCP listener is bound to
0.0.0.0:Q, and the peer sends an MP_JOIN to A:Q. The key is then 0.0.0.0:Q,
which does not match the announced entry in mptcp_pm_announced_lookup():

	if (mptcp_addresses_equal(&entry->addr, addr, true))

The helper returns -1 and the join is reset with MPTCP_RST_EPROHIBIT. The
check in subflow_syn_recv_sock() does the same lookup with the listener.

The listeners created by the in-kernel PM are bound to the endpoint address,
so they are not affected.

Could the lookup use the local address from the request socket instead, as
tcp_v4_init_req() stores the packet destination there?

> +			/* The userspace PM has already given the right ID */
> +			if (!mptcp_pm_is_userspace(subflow_req->msk))

[Severity: Medium]
Is this comment always accurate at this point in the series?

Take the initial address IP announced with port P and ID N by a userspace PM.
MPTCP_PM_CMD_SUBFLOW_DESTROY on a subflow using it does this in
mptcp_pm_nl_subflow_destroy_doit() in net/mptcp/pm_userspace.c:

	mptcp_userspace_pm_delete_local_addr(msk, &addr_l);

This removes the (IP, P, N) entry from userspace_pm_local_addr_list, but the
announcement stays in pm.anno_list.

A later MP_JOIN to port P is then still accepted, but the local ID lookup no
longer finds an exact port match:

mptcp_pm_userspace_get_local_id()
  mptcp_userspace_pm_lookup_addr()
    return wildcard;    <-- the port 0 entry, with ID 0

Would the SYN/ACK then carry ID 0 instead of N, so that a later RM_ADDR for N
does not close this subflow on the peer?

This looks resolved later in the series, by "mptcp: pm: userspace: keep addr
on subflow destroy" together with "mptcp: pm: userspace: keep known addr on
connect error". Should those come before this patch?

> +				subflow_req->local_id = local_id;

[Severity: Low]
This isn't a bug, but could a selftest be added for this assignment in
subflow_check_req()?

In tools/testing/selftests/net/mptcp/mptcp_join.sh, the signal endpoints with
a port use 10.0.2.1, 10.0.3.1 or dead:beef:2::1, while the tests connect to
10.0.1.1 or dead:beef:1::1. For example, in add_addr_ports_tests():

	pm_nl_add_endpoint $ns1 10.0.2.1 flags signal port 10100

For these addresses, mptcp_pm_kernel_get_local_id() already returns the ID of
the endpoint with the port, so the tests pass with or without this line.

Would a variant of "remove single address with port" using 10.0.1.1 port
10100, checked with chk_rm_nr, cover the case from the commit message?

>  			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINPORTSYNRX);
>  		}
>  
> @@ -1014,7 +1020,7 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
>  				pr_debug("ack inet_sport=%d %d\n",
>  					 ntohs(inet_sk(sk)->inet_sport),
>  					 ntohs(inet_sk((struct sock *)owner)->inet_sport));
> -				if (!mptcp_pm_announced_has_ssk(owner, sk)) {
> +				if (mptcp_pm_announced_get_id(owner, sk) < 0) {

[Severity: Low]
This isn't a bug introduced by this patch, but should the returned ID also be
compared with subflow_req->local_id here in subflow_syn_recv_sock()?

The local ID is chosen when the SYN is handled in subflow_check_req(), and the
child inherits it in subflow_ulp_clone():

	subflow_set_local_id(new_ctx, subflow_req->local_id);

If the same address and port are withdrawn, then announced again with another
ID between the SYN and the third ACK, this check still passes and the subflow
keeps the old ID.

A later local removal with the new ID would then skip this subflow in
mptcp_pm_rm_addr_or_subflow():

	if (rm_type == MPTCP_MIB_RMSUBFLOW && id != rm_id)

With the userspace PM, this needs MPTCP_PM_CMD_REMOVE followed by
MPTCP_PM_CMD_ANNOUNCE during the handshake, with the listener kept open. With
the in-kernel PM, it needs the syncookie path, where
mptcp_token_join_cookie_init_state() restores the ID saved at SYN time.

The first removal already sends an RM_ADDR with the old ID, so a Linux peer
would normally close the subflow.

[Severity: Medium]
This is a pre-existing issue, but can this check in subflow_syn_recv_sock()
race with the removal of the endpoint?

pm.lock is released before mptcp_finish_join() makes the subflow visible, so
this sequence looks possible:

CPU0
mptcp_nl_remove_subflow_and_signal_addr()
  lock_sock(sk);

CPU1
subflow_syn_recv_sock()
  mptcp_pm_announced_get_id()    <-- still announced, check passes

CPU0
  remove_subflow = mptcp_pm_has_subflow_saddr(msk, addr);
      <-- only walks conn_list, returns false
  mptcp_pm_remove_announced()
      <-- mptcp_pm_rm_subflow() is then skipped

CPU1
  mptcp_finish_join()
    list_add_tail(&subflow->node, &msk->join_list);
      <-- the msk is owned by CPU0

CPU0
  release_sock(sk);
    __mptcp_flush_join_list()
      list_move_tail(&subflow->node, &msk->conn_list);

The announcement is not checked again when the join list is flushed. Would the
subflow then stay open locally for a removed endpoint, until the peer closes
it?

With this patch, the peer links the subflow to the announced ID, so the queued
RM_ADDR should let it close its side.

>  					SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MISMATCHPORTACKRX);
>  					subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
>  					goto dispose_child;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd%40kernel.org
