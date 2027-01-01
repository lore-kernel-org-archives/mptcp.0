Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802245;
	b=ZSHyplBwzduYeWQd6BDPramyLGYga7eFXsaHNeBwmVPEUkcAsepZ6ujwBPh6OW65YHgd
	 /6YzMH+4oiDte5yNIG62AUeKcGgUrtgCCEp7wPrsueFlNY5gTgIFe9g61LGAqioKSGsv1
	 1CqV70cmQfEfZ3gTdVO7vZhAmtWtSCzyhipXeUvrWTJkB8zH2zvg8DwkWozCeCgDxJFuD
	 pFS39TryOM8IBpegvI4+FvbiwMhTVhHw8kMW2u891ra9CXzuhEGsJUAseuMZz6me1Q6nh
	 W/bLABVLScq/VAXOTOrfb2whAIBpt100N1U+SrUfZFwD3Mu1r8FTq6KJWkiccGi7i6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802245;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H0elafYgw2tapTcCR/IsXEni52BeX02EbDpfRlHyLSw=;
	b=MCCZvXHUsiM6l9q8yOc4lkePyYUFxE6YrIkvmZe3lr3X2Gp2ikA94iMlVeILT4WSj6qN
	 IWqgH2O23N1tJ/yPoNuulr0WHNN8KMNTkf5bFWLbi3NIIBKisTS6UeJVK8E3gjmxXvo4s
	 i4JJ+ATjEwyFCWX0WQ8gliyoB9wnBe6fEVf+IykRSut01+PPPLvzq2l67JK+VyBvsYBED
	 tmMXWvCnV4iVhx69gCX49p+bpIlDPB7oLSvOE5EdKYmg+jiZ2RTcXmEqieS7Vr/Fq1Jxc
	 nK1eor1JdpJOOXJq8zA3WS1Jgi8NIk9zb0//md7vkQnh1ZbkgBPrvwdivFdV5jECHPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyE8zHoN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06A2606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyE8zHoN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7D51F000C4;
	Fri,  1 Jan 2027 11:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802244;
	bh=H0elafYgw2tapTcCR/IsXEni52BeX02EbDpfRlHyLSw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FyE8zHoNhBhjHFBdUlmy5v+ebwA6QBzyYURH9cqxXA11ffxzMb5UnWN7Xpur7YMUV
	 V5GVE9KnXSU3kU5ur48fV7MMldkERpS6//SMTX732SWlLDSH1u/yfgEEGdSfWa8+K2
	 6k90+UZSGPjESJnoYxaNIOFpsIQ1coPhP8pxbgi5joAZ81N0S90FuyHyBSuIcP52dr
	 +CgdlDZ5zP7N3quSFLawXQgX3O7B25Fm+vx6PMLHXiHXfpJ+WvFQx5CKgO6ICObpie
	 UoxsABo/FSCprXIc1I1gKoJHOjhEuEO3wYF9+hznmHBxBPxRHmYuMfBXwXV8QHFZFp
	 ke9wB1Nvbws8A==
Subject: Re: [PATCH mptcp-net v11 01/21] mptcp: pm: userspace: lookup: match
 port in priority
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:23 +0000
Message-ID: <179880224387.3131.17918426040551156841@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-1-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-1-22f201fcdea3@kernel.org>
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

Critical: 0 · High: 0 (1) · Medium: 2 (3) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] An MP_JOIN SYN rejected because it targets a port that was not
  announced now leaves a port-less {A, port 0, auto ID} entry in the…
- [Medium] At this commit, MPTCP_PM_CMD_SUBFLOW_DESTROY selects the
  address entry to delete by address and port only, without checking…
- [Low] The local ID and the backup flag of a subflow come from two
  lookups in two separate pm.lock sections:…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but msk->pm.ops
  can be dereferenced after having been set to NULL.
- [Medium] At this commit, the port-priority matching is not reached for
  local ID selection on the initial subflow's address.
- [Medium] This problem wasn't introduced by this patch, but for
  MPTCP_PM_CMD_SET_FLAGS without a local port,…
- [Medium] At this commit, mptcp_pm_nl_remove_doit()
  (net/mptcp/pm_userspace.c:351) unlinks and frees a local address entry…

--

mptcp: pm: userspace: lookup: match port in priority

This commit makes the userspace PM local address lookup prefer an entry with
the same port, before falling back to an entry without a specific port.
Entries created by the kernel are no longer linked to a port, and the lookup
and the creation of such entries are now done under the same pm.lock section.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index ca501078ace7d..76aed0340d246 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -31,13 +31,19 @@ static struct mptcp_pm_addr_entry *
>  mptcp_userspace_pm_lookup_addr(struct mptcp_sock *msk,
>  			       const struct mptcp_addr_info *addr)
>  {
> -	struct mptcp_pm_addr_entry *entry;
> +	struct mptcp_pm_addr_entry *entry, *wildcard = NULL;
>  
>  	mptcp_for_each_userspace_pm_addr(msk, entry) {
> -		if (mptcp_addresses_equal(&entry->addr, addr, false))
> -			return entry;
> +		if (mptcp_addresses_equal(&entry->addr, addr, false)) {
> +			if (addr->port == entry->addr.port)
> +				return entry;

[Severity: Medium]
Can MPTCP_PM_CMD_SUBFLOW_DESTROY now remove the entry of another ID?

mptcp_pm_nl_subflow_destroy_doit() finds the right ssk, but the entry to
delete is then selected by address and port only:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_delete_local_addr() {
	...
	entry = mptcp_userspace_pm_lookup_addr(msk, &addr->addr);
	if (!entry)
		return -EINVAL;
	...
	list_del_rcu(&entry->list);
	...
}

For example:

  - a subflow uses {B, port 0, id 1} with the source port P
  - the daemon announces B:P with id 2
  - the daemon destroys the subflow, giving B:P as local address

The exact match on id 2 is removed here instead of id 1. The fallback to a
port-less entry linked to another ID looks possible as well.

After that, MPTCP_PM_CMD_REMOVE fails for id 2, and this ID can be given to
another address.

This is resolved later in the series by "mptcp: pm: userspace: keep addr on
subflow destroy", where the destroy command no longer deletes any address
entry.

[Severity: Low]
With this exact-port priority, can a subflow get its local ID from one entry
and its backup flag from another one?

mptcp_pm_userspace_get_local_id() and mptcp_pm_userspace_get_priority() do
two lookups, in two separate pm.lock sections:

CPU0 (MP_JOIN SYN to A:P)              CPU1 (MPTCP_PM_CMD_ANNOUNCE)
subflow_token_join_request()
  mptcp_pm_get_local_id()
    finds or creates {A, 0, id 5}
    returns 5
                                       adds {A, P, id 7}, backup flag set
  mptcp_pm_is_backup()
    exact match on {A, P, id 7}
    returns true

The subflow then has local ID 5, with the backup flag of ID 7. Before this
patch, both lookups returned the older entry in this interleaving.

Subflows created from any address, via subflow_chk_local_id(), seem to be
affected too, and the two lookups are still separate at the end of the
series.

Would it make sense to get the ID and the flags from the same entry, in one
critical section?

> +
> +			if (!wildcard && (!addr->port || !entry->addr.port))
> +				wildcard = entry;
> +		}
>  	}

[Severity: Medium]
This is a pre-existing issue, but can MPTCP_PM_CMD_SET_FLAGS without a local
port update the entry of one ID, and send the MP_PRIO on a subflow using
another ID?

mptcp_userspace_pm_set_flags() resolves the local address twice:

	entry = mptcp_userspace_pm_lookup_addr(msk, &local->addr);
	...
	ret = mptcp_pm_mp_prio_send_ack(msk, &local->addr, &rem, bkup);

With {B, port P, id 1} and {B, port 0, id 2} in the list, and the remote
address of the id 1 subflow, the lookup returns id 2.

On the other hand, mptcp_pm_mp_prio_send_ack() ignores the local port when it
is 0, and picks the id 1 subflow:

	if (!mptcp_addresses_equal(&local, addr, addr->port))
		continue;

The stored backup flag then no longer matches what was signalled to the peer,
and later subflows can inherit the wrong priority.

The notes under the commit message list this case as not handled, and it is
still present at the end of the series. The previous address-only lookup could
also pick the wrong entry, depending on the insertion order.

> -	return NULL;
> +
> +	return wildcard;
>  }
>  
>  static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
> @@ -58,11 +64,21 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
>  		ret = -EINVAL;
>  		goto append_err;
>  	}
> +
> +	if (needs_id) {
> +		e = mptcp_userspace_pm_lookup_addr(msk, &entry->addr);
> +		if (e) {
> +			ret = e->addr.id;
> +			goto append_err;
> +		}
> +
> +		/* Same ID for all the subflows using this address */
> +		entry->addr.port = 0;

[Severity: Medium]
Can an MP_JOIN SYN that ends up being rejected leave a port-less entry here,
and block a later request from the daemon?

In subflow_check_req(), the local ID, and so the list entry, is allocated
before the port is checked:

net/mptcp/subflow.c:subflow_check_req() {
	...
	subflow_req->msk = subflow_token_join_request(req);
	...
	if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
		...
		if (!mptcp_pm_announced_has_ssk(subflow_req->msk, sk_listener)) {
			...
			return -EPERM;
		}
	...
}

If the SYN has a valid token but targets a listener on A:P1 that was not
announced, with A not being the initial address and P1 not being the msk port,
{A, port 0, auto ID} is added, and the -EPERM path does not remove it.

A later MPTCP_PM_CMD_ANNOUNCE or MPTCP_PM_CMD_SUBFLOW_CREATE for A, without a
port and with another ID, then has addr_match set but not id_match, and fails
with -EINVAL.

Before this patch, the leftover entry kept the port P1, and did not conflict
with such a request.

The commit message mentions this restriction after a received MP_JOIN, but
does it also intend to cover rejected ones? The behaviour is still there at
the end of the series.

Could the port be checked before allocating the ID, or the newly added entry
be removed on rejection?

> +	}
> +
>  	mptcp_for_each_userspace_pm_addr(msk, e) {
>  		addr_match = mptcp_addresses_equal(&e->addr, &entry->addr, true);
> -		if (addr_match && entry->addr.id == 0 && needs_id)
> -			entry->addr.id = e->addr.id;
> -		id_match = (e->addr.id == entry->addr.id);
> +		id_match = !needs_id && e->addr.id == entry->addr.id;
>  		if (addr_match || id_match)
>  			break;
>  		__set_bit(e->addr.id, id_bitmap);

[Severity: Medium]
This is a pre-existing issue, but is msk->pm.local_addr_used missing a
decrement when an entry added by this function is removed with
MPTCP_PM_CMD_REMOVE?

The counter is incremented in mptcp_userspace_pm_append_new_local_addr() when
a new entry is added, but mptcp_pm_nl_remove_doit() only unlinks and frees it:

net/mptcp/pm_userspace.c:mptcp_pm_nl_remove_doit() {
	...
	list_del_rcu(&match->list);
	spin_unlock_bh(&msk->pm.lock);
	...
}

After an announce followed by a remove for the same ID, the value exposed via
mptcpi_local_addr_used stays too high.

This is resolved later in the series by "mptcp: pm: userspace: decrement
local_addr_used when remove".

> @@ -143,22 +159,6 @@ mptcp_userspace_pm_lookup_addr_by_id(struct mptcp_sock *msk, unsigned int id)
>  static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
>  					   struct mptcp_pm_addr_entry *skc)
>  {

[ ... ]

>  	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);

[Severity: Medium]
This isn't a bug introduced by this patch, but is the port-aware lookup
reached when the address is the one of the initial subflow?

mptcp_pm_get_local_id() compares the addresses without the port, and returns
before calling the userspace PM:

net/mptcp/pm.c:mptcp_pm_get_local_id() {
	...
	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false))
		return 0;
	...
	return msk->pm.ops->get_local_id(msk, &skc_local);
}

If the daemon announced the initial address A0 with port 1234 and id 5, an
MP_JOIN to A0:1234 still gets ID 0, which is then sent in the MP_JOIN SYN/ACK.
Its backup flag comes from the port-aware lookup in
mptcp_pm_userspace_get_priority(), so from the id 5 entry.

A later RM_ADDR for id 5 would then not close this subflow.

This is resolved later in the series: "mptcp: pm: userspace: no ID0 exception
for RM_ADDR" skips this shortcut for the userspace PM, and "mptcp: pm: kernel:
use announced ID for initial addr:port" handles the in-kernel PM.

[Severity: High]
This is a pre-existing issue, but can msk->pm.ops be NULL when this callback
is about to be called from the MP_JOIN SYN path?

mptcp_pm_get_local_id() and mptcp_pm_is_backup() dereference msk->pm.ops
without a lock or a NULL check, while mptcp_pm_ops_release() clears it without
pm.lock or a grace period:

CPU0 (MP_JOIN SYN)                     CPU1 (close or disconnect)
subflow_token_join_request()
  msk = mptcp_token_get_sock()
                                       mptcp_destroy_common()
                                         mptcp_token_destroy(msk)
                                         mptcp_pm_destroy(msk)
                                           mptcp_pm_ops_release()
                                             msk->pm.ops = NULL
  mptcp_pm_get_local_id()
    msk->pm.ops->get_local_id()

The reference taken by mptcp_token_get_sock() keeps the msk alive, but not the
ops pointer, and mptcp_token_destroy() only prevents new lookups. The same
window exists for msk->pm.ops->get_priority(), called just after from
mptcp_pm_is_backup().

The MPTCP_PM_DESTROYING check in mptcp_userspace_pm_append_new_local_addr()
does not seem to help, as it is only reached through this pointer.

The same unlocked accesses and release sequence are still there at the end of
the series.

>  }
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
