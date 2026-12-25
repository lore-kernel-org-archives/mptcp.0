Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198697;
	b=TbxoHXURRwREa2dVF+PtPqJTayS7LiYMAlN0CJGEqjrOQ2s/SOXUNitEBM6R/VwNboNG
	 DP6V2YtOgr8s5oG7y/PMNeQ8YEGIaOtp4HppKVT78I/RHovqXAGzLQYSyiHFacvRmlRhz
	 52S3MST3G2Ob3SFkZ3ACv7dx6fKIXI7GoDE1opfpWsC1wve45SJqMWppDvet3oY7ZNsZV
	 AHF3mgF2GkNlxajGfP9yMKjEUltkydUylMZbWK6TB+mCMPJHiRZnROV19c9Yec5o0/I8O
	 uiQ7nDqS756WgFA7JsMfg81W/JTTreVyWX3jX1gZ8yq1tOxm1bl/kPM2BqTpaOHp/jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198697;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sVugC9BalJAYkqxFFEVhbfsK3jgd+Pbk64sVICWch2Y=;
	b=4X2c6nzk0vFuDmsR/vcO/5uMj/Tfz6J7tHiW/K4MjxiqO4QFPWMvUzNCnZv2KmHETZdG
	 HjSYDS0MRdrGkwXO3T1VQcykbg7iGcxS2ygihJX7YNUoz8zetj6Sm2kprDUzLbFkCyYHm
	 P93PBJnN2Phk3mI+ithjPeeT+cuNo1nomciuQjrAPZ2wUFYTERrz5xIcx7wAcnVedv8yC
	 TBv8FDbPuTF7VDMIh0l7rj0OfAeEA+xkGR3dUvV6fJi+Whjrnu3vE00KA/WnLHQ7ppGWp
	 eXt9A8MBRGDmLvE2JCsMljilMh7/jVjrdcs12n97+g36HemxqggdUbJBEJfBw+V2RYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdQABVd0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF60A606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 11:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdQABVd0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BC0E1F000DD;
	Fri, 25 Dec 2026 11:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198697;
	bh=sVugC9BalJAYkqxFFEVhbfsK3jgd+Pbk64sVICWch2Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RdQABVd0aIXwhTQN8x27x5et4EVHjaXVJkTgKWbAnyL+DOBivWT2418p0xfwTNei1
	 4s+VldsOCwva4ryOyYzJELlqNvWrY5dcaTVVtcQLVgkn0DEdi78BecAIgIMuYeMYf8
	 MmsedmXgG0z9dvUFMCrC5oTS1/90Sp1qoK7s56xns/rycIcMASgNNLnhsSTY9lt1B9
	 TiVXztY4ZZk0x3XqTwnPj0+FqKna3NKbm7JcDKBOxLZCKDH1BhehSczqdEvtZhEzgc
	 Fuh70xGp4AniVjjLVjOHPT11UH0IzWVnyhUke7twDGItGCmOVxMYkbEyd4XhIyla07
	 UNXpfibYQHM7Q==
Subject:
 Re: [PATCH mptcp-net v2 16/16] mptcp: pm: kernel: laminar: set ID 0 if needed
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 25 Dec 2026 11:38:17 +0000
Message-ID: <179819869707.3131.6783949624951678532@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-16-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-16-92406df01764@kernel.org>
X-sashiko-severity: High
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

Critical: 0 · High: 2 · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix does not work when msk->mpc_endpoint_id has not been set
  before the initial subflow is closed, which can happen when the only…
- [High] The new check in fill_local_laminar_endp() assumes
  msk->mpc_endpoint_id is in sync with pernet->endp_list, but a new…
- [Medium] The new ID 0 translation in fill_local_laminar_endp()
  (net/mptcp/pm_kernel.c:579-580) trusts msk->mpc_endpoint_id, but this…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but an endpoint
  with the 'signal' and 'laminar' flags plus a port is accepted, then…

--

mptcp: pm: kernel: laminar: set ID 0 if needed

This commit makes fill_local_laminar_endp() use address ID 0 when the
selected laminar endpoint is the one linked to the initial subflow. Before,
the endpoint's own ID was used, so the peer saw the same address with two
different IDs, and the subflow was not closed when the endpoint was removed.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 4b450f543bde8..8d024c35f1d10 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -575,6 +575,10 @@ fill_local_laminar_endp(struct mptcp_sock *msk, struct mptcp_addr_info *remote,
>  		    local->addr.id != msk->mpc_endpoint_id)
>  			msk->pm.local_addr_used++;
>  
> +		/* Special case for ID0: set the correct ID */
> +		if (local->addr.id == msk->mpc_endpoint_id)
> +			local->addr.id = 0;
> +

[Severity: High]
Does this condition in fill_local_laminar_endp() still work when
msk->mpc_endpoint_id has not been set before the initial subflow is closed?

This looks possible when only laminar endpoints are configured, because
mptcp_pm_kernel_init() does not take them into account:

net/mptcp/pm_kernel.c:mptcp_pm_kernel_init() {
	...
	WRITE_ONCE(pm->work_pending,
		   (!!mptcp_pm_get_endp_subflow_max(msk) &&
		    subflows_allowed) ||
		   !!mptcp_pm_get_endp_signal_max(msk));
	...
}

mptcp_mpc_endpoint_setup() is then normally not called before the first
ADD_ADDR is received. If the initial subflow has been closed before that,
its local address can already be cleared, while msk->first is still set:

__mptcp_close_ssk()
  __mptcp_subflow_disconnect()
    tcp_disconnect()
      inet_bhash2_reset_saddr()

mptcp_mpc_endpoint_setup() then looks up the any-address, finds no endpoint
and leaves mpc_endpoint_id at 0. It still sets
MPTCP_PM_MPC_ENDPOINT_ACCOUNTED, so the lookup is not retried.

For example, take a server with a wildcard listener and one laminar endpoint
(ID 1) on the address used by the connection:

  - the client adds a second subflow to the same server address, which has
    local ID 0 on the server
  - the initial subflow is reset
  - the client sends its first ADD_ADDR on the second subflow

Here the new check compares 1 with 0, and the subflow is created with ID 1
from the initial subflow's address. When the endpoint is removed, only ID 1
is used, so the subflow with ID 0 stays established. Isn't that the issue
described in the commit message?

Could the endpoint address be compared with the initial local address stored
in the msk instead, as done in mptcp_pm_get_local_id() and
mptcp_nl_add_subflow_or_signal_addr()? That would not depend on msk->first.

[Severity: High]
Can fill_local_laminar_endp() also see a new endpoint before
msk->mpc_endpoint_id has been updated for this msk?

mptcp_pm_nl_append_new_local_addr() publishes the entry in endp_list under
pernet->lock. mpc_endpoint_id is only updated later, under each msk's lock,
when mptcp_nl_add_subflow_or_signal_addr() iterates over the sockets:

		if (mptcp_addresses_equal(addr, &mpc_addr, addr->port))
			msk->mpc_endpoint_id = addr->id;

Suppose the endpoint linked to the initial subflow is removed, which closes
this subflow and resets mpc_endpoint_id to 0, while another subflow keeps
the connection alive. The same address is then added again as a laminar
endpoint with ID 5:

CPU0
mptcp_pm_nl_add_addr_doit()
  mptcp_pm_nl_append_new_local_addr()
    list_add_tail_rcu(&entry->list, &pernet->endp_list);

CPU1
mptcp_worker() handles an ADD_ADDR for this msk
  mptcp_mpc_endpoint_setup()
    returns early, MPTCP_PM_MPC_ENDPOINT_ACCOUNTED is already set
  fill_local_laminar_endp()
    compares 5 with 0, the subflow is created with ID 5

CPU0
  mptcp_nl_add_subflow_or_signal_addr()
    msk->mpc_endpoint_id = 5

When the endpoint is removed later, mptcp_endp_get_local_id() returns 0, so
mptcp_pm_rm_subflow() looks for ID 0. Does the subflow with ID 5 then stay
established?

If the endpoint also has the subflow flag, local_addr_used is incremented
here too, but not decremented at the removal because ID 0 is used there.

Comparing the endpoint address with the msk's initial local address would
also avoid depending on when mpc_endpoint_id is updated.

[Severity: Medium]
Can msk->mpc_endpoint_id be a leftover from a previous connection when
fill_local_laminar_endp() uses it here?

mptcp_disconnect() calls mptcp_pm_data_reset(), but mpc_endpoint_id is a
direct member of struct mptcp_sock and neither function resets it. After a
reconnect, mptcp_mpc_endpoint_setup() only writes it when an endpoint matches
the new initial address:

net/mptcp/pm_kernel.c:mptcp_mpc_endpoint_setup() {
	...
	entry = __lookup_addr(pernet, &mpc_addr);
	if (entry) {
		__clear_bit(entry->addr.id, msk->pm.id_avail_bitmap);
		msk->mpc_endpoint_id = entry->addr.id;
	...
}

The sequence would be:

  - a socket connects from address A, linked to laminar endpoint ID X
  - it is disconnected with connect(AF_UNSPEC), then reconnected from
    address B, which has no endpoint
  - the initial subflow (ID 0, address B) is closed, while another subflow
    with a non-zero local ID keeps the connection alive
  - an ADD_ADDR is received, and endpoint X is selected here

The ID is then changed from X to 0, and the peer sees ID 0 used for address
A, although ID 0 is address B on this connection. Before this patch, ID X was
sent, which was correct in this case.

The missing reset is older than this patch, but the wrong ID sent by the
laminar path is new. Should mpc_endpoint_id be reset on disconnect, or when
no endpoint matches in mptcp_mpc_endpoint_setup()? Comparing the endpoint
address with the msk's initial local address would avoid this as well.

>  		msk->pm.extra_subflows++;
>  		found = 1;
>  		break;

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can
fill_local_laminar_endp() stop here on an endpoint with a port that can't be
used as the source of a new subflow?

An endpoint with the signal and laminar flags plus a port is accepted by
mptcp_pm_nl_add_addr_doit(), because address_use_port() doesn't look at the
laminar flag:

	return (entry->flags &
		(MPTCP_PM_ADDR_FLAG_SIGNAL | MPTCP_PM_ADDR_FLAG_SUBFLOW)) ==
		MPTCP_PM_ADDR_FLAG_SIGNAL;

A listening socket is then created on this address and port. When an ADD_ADDR
is received, fill_local_laminar_endp() copies the address with its port:

		local->addr = entry->addr;

kernel_bind() in __mptcp_subflow_connect() then uses the address and port
already owned by the endpoint's listener, and fails with -EADDRINUSE.

Endpoints with a port are added at the head of endp_list, and the loop stops
at the first match. Other usable laminar endpoints of the same family are
then not tried, and no subflow is created for the announced address.

Should the validation reject the laminar flag with a port, or should
fill_local_laminar_endp() skip such entries or clear the port?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764%40kernel.org
