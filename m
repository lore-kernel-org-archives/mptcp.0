Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797766745;
	b=HVoWPtumns+a/aKZOmgq8lgVfh8KEycG6k4IJLHEsjAhDdlf1NOQcU6hipicoE7g4XN1
	 yH/IfTHJE/NG3lWTiefqsuP/5bmdn4GjXaTIShXDUBz5fsHVPgQhDQtsFLzOojaqNg17V
	 vWhgDKVDA7UjVvypUR7odmSMvTVHV+Nl0ym9ajH+kJogSXbjHtgEMqVZmvi1vds5Bd0S+
	 lu6BFi/cJlI4cCcuiwf/cM6/ur6JS4M3BLnf37rVenOfqkCag3VHCCWrXCMxkemVZed3M
	 wkijRtAxfwHZddC+g2/kbsq7JSL+1Xl84nhTPLcAIcEQ1U/MTiTOQXOH0/Wwu26axCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766745;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CfEg/la4qfoXb0U+KHHD4O6iAfVpsBrgluzBSCJiD4Y=;
	b=GZm1ANET7gFkJT8jzLEB9t47I458Y7LyVpU5ykMFrMIMvKPWfmfkm2XajkMtuYiVVlNA
	 kXiAit9NrFzLZ/gYjVVzn0mNUsgJRxiF6G449vpyXICwEdZp3ZUXQ1wUbjDoCRSBQeEts
	 ABOLRu/hEQfnNHc/VIfSz3gJnt9NdzDwjEyPSUrpN3XVMwwbsqr4H6cdPyEqzb4kTuEgb
	 nd5m7W1OmEj06Ad6BCBkrevPbEuK6hi9eeFXB8s7TqCgxiKVVMjeQSRNSDYIgXv1K7ec2
	 unvmvnI0jhXrXo8l0HdbFK2i7bIa18zHyQgVMOiRDKN9r0G7/NxaejSj+iy9Y4RNNtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4AwVgpl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB672606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4AwVgpl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859891F000DE;
	Sun, 20 Dec 2026 11:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766745;
	bh=CfEg/la4qfoXb0U+KHHD4O6iAfVpsBrgluzBSCJiD4Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z4AwVgplCx3EUm8NZ2lYkPy3mEvlCtxYRbsyof5jNgcZrWKCzXh/DeKoiK/rUaN3/
	 fmQjHix/BR16HZK1718cClTDUoby2Ig6zQw9DN7wvWaaM/rR/v79SX1Xop0+wcAHQB
	 pfIXbj4f5/mPLI9AhIPn2zNSnbv1xpfX1nKnlTkSB5EL7lzSxwcFrc3JFGOpKmyDWA
	 mc2v8NlhCE3nNA3QzB2LesU+jNs8iypkv0/9YsiVRtlwthwDJsWV/ML+iLY4RPi2kE
	 jZtUPFx/l2NVQb51tEpeX5MbIYLmYXU03T+9+CSlzdh8sNkekUJNf8fuzn9x959AyV
	 CVIe1CZ0bgTHA==
Subject: Re: [PATCH mptcp-next mptcp-net v6 13/15] mptcp: pm: userspace: keep
 addr on subflow destroy
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sun, 20 Dec 2026 11:39:05 +0000
Message-ID: <179776674512.3145.13502842299678293000@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-13-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-13-97023dab5c3e@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch changes what MPTCP_PM_CMD_SUBFLOW_DESTROY means to
  userspace PM daemons.
- [Medium] SUBFLOW_DESTROY no longer deletes the entry, so an entry that
  mptcp_pm_nl_subflow_create_doit() stored with an explicit local port…
- [Medium] The commit message says the helper 'is now only used for new
  entries, when a subflow cannot be created', so no refcount is needed,…
- [Low] The commit message hides that this patch fixes a real, user-
  visible bug, and there is no Fixes: tag.
- [Low] The new comment above mptcp_userspace_pm_delete_local_addr() says
  non-new entries 'are kept until a RM_ADDR is sent, even without…

--

mptcp: pm: userspace: keep addr on subflow destroy

With the userspace PM, this patch stops removing the local address entry
when a subflow is destroyed via MPTCP_PM_CMD_SUBFLOW_DESTROY. The helper
mptcp_userspace_pm_delete_local_addr() is now only used to drop new
entries when a subflow cannot be created, and the ID0 exception and the
refcount TODO are removed from it.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/403

> With the userspace PM, the address entries should not be removed from
> the local address list when a subflow is deleted, but only when a
> REMOVE_ADDR is sent.

[Severity: Low]
Should the commit message describe the user-visible failure fixed here,
and should it carry a Fixes: tag?

Since commit 24430f8bf516 ("mptcp: add address into userspace pm list"),
mptcp_pm_nl_subflow_destroy_doit() has also freed the local address entry.
That includes announced (signal) entries found through the wildcard match
in mptcp_userspace_pm_lookup_addr().

A later MPTCP_PM_CMD_REMOVE for that ID then fails in
mptcp_pm_nl_remove_doit():

	match = mptcp_userspace_pm_lookup_addr_by_id(msk, id_val);
	if (!match) {
		spin_unlock_bh(&msk->pm.lock);
		release_sock(sk);
		goto out;
	}

So RM_ADDR can never be sent for an address the peer still considers
announced. The old "userspace pm add & remove address" test in
mptcp_join.sh encoded this with "chk_rm_nr 1 1 invert".

The sibling patch "mptcp: pm: userspace: keep known addr on connect error"
carries Fixes: 24430f8bf516 and describes its failure plainly. Without a
similar tag here, could stable end up with only the connect-error half of
the fix? The uAPI semantic change mentioned further below also makes the
backport harder.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index a12ccdaee1cc2..c8cf1dc8a2332 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -120,10 +120,8 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
>  	return ret;
>  }
>  
> -/* If the subflow is closed from the other peer (not via a
> - * subflow destroy command then), we want to keep the entry
> - * not to assign the same ID to another address and to be
> - * able to send RM_ADDR after the removal of the subflow.
> +/* Only for new entries, after an error: the other ones are kept until a RM_ADDR
> + * is sent, even without subflows, as the address might still be available.
>   */

[Severity: Low]
Is "kept until a RM_ADDR is sent" accurate here?

mptcp_userspace_pm_remove_addr_entry() only sends RM_ADDR in some cases:

	if (mptcp_pm_announced_remove(msk, &entry->addr))
		anno_nr++;
	else if (!mptcp_pm_has_subflow_saddr(msk, &entry->addr))
		return;

Take an entry that SUBFLOW_CREATE created and that was never announced,
where the only subflow using it has been destroyed. __mptcp_close_ssk()
has already unlinked that subflow from conn_list:

	dispose_it = msk->free_first || ssk != msk->first;
	if (dispose_it)
		list_del(&subflow->node);

So mptcp_pm_nl_remove_doit() frees the entry and no RM_ADDR is sent.
A selftest patch later in the series says the same thing: "Only the
local address entry is cleared here: no RM_ADDR is sent".

Would "kept until a REMOVE command" be more accurate, both here and in
the commit message?

>  static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
>  						struct mptcp_pm_addr_entry *addr)
> @@ -135,16 +133,10 @@ static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
>  	if (!entry)
>  		return -EINVAL;
>  
> -	/* Linked to the initial subflow: only removed with RM_ADDR */
> -	if (is_init_id0(entry))
> -		return 0;
> -
> -	/* TODO: a refcount is needed because the entry can
> -	 * be used multiple times (e.g. fullmesh mode).
> -	 */
>  	list_del_rcu(&entry->list);
> +	if (!is_init_id0(entry))
> +		msk->pm.local_addr_used--;
>  	sock_kfree_s(sk, entry, sizeof(*entry));
> -	msk->pm.local_addr_used--;
>  	return 0;
>  }

[Severity: Medium]
The commit message says this helper "is now only used for new entries,
when a subflow cannot be created: no need to keep an exception for the
initial ID0 entry, nor to add a refcount". Is a new entry really used
only by the failing subflow?

In mptcp_pm_nl_subflow_create_doit(), is_new is set under pm.lock inside
mptcp_userspace_pm_append_new_local_addr(). pm.lock is then dropped
for the connect and only taken again for the delete:

	lock_sock(sk);
	err = __mptcp_subflow_connect(sk, &local, &addr_r);
	release_sock(sk);

	if (err) {
		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);

		if (is_new) {
			spin_lock_bh(&msk->pm.lock);
			mptcp_userspace_pm_delete_local_addr(msk, &entry);
			spin_unlock_bh(&msk->pm.lock);
		}
	}

In that window, an incoming MP_JOIN to the same local address can pick
up the new entry's ID from softirq. That path holds only pm.lock, not the
msk socket lock:

subflow_token_join_request()
  mptcp_pm_get_local_id()
    mptcp_pm_userspace_get_local_id()
      mptcp_userspace_pm_lookup_addr()

If the local connect then fails, the entry is freed and local_addr_used
is decremented. The joined subflow keeps using that ID, but no entry
backs it any more.

A later MPTCP_PM_CMD_REMOVE for that ID would then fail with -EINVAL,
and the ID could be given to a different address.

This window already existed, because the old code always deleted the
entry on connect error. Still, does removing the refcount TODO assume
that new entries are exclusive, which isn't guaranteed here?

> @@ -547,9 +539,6 @@ int mptcp_pm_nl_subflow_destroy_doit(struct sk_buff *skb, struct genl_info *info
>  		goto release_sock;
>  	}
>  
> -	spin_lock_bh(&msk->pm.lock);
> -	mptcp_userspace_pm_delete_local_addr(msk, &addr_l);
> -	spin_unlock_bh(&msk->pm.lock);
>  	mptcp_subflow_shutdown(sk, ssk, RCV_SHUTDOWN | SEND_SHUTDOWN);
>  	mptcp_close_ssk(sk, ssk, mptcp_subflow_ctx(ssk));
>  	MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_RMSUBFLOW);

[Severity: Medium]
This changes what MPTCP_PM_CMD_SUBFLOW_DESTROY means for existing
userspace PM daemons. Since 24430f8bf516, destroying a subflow also
released its local address entry and its ID.

Is this regression for existing userspace intended? If so, could the
commit message describe it? The message currently mentions only the
selftests.

Daemons can see the change in several ways.

The sequence SUBFLOW_CREATE (id N, addr A), SUBFLOW_DESTROY,
SUBFLOW_CREATE (id N, addr B) used to work. Now
mptcp_userspace_pm_append_new_local_addr() finds the stale (A, N) entry
with id_match set and addr_match clear. It returns -EINVAL ("did not
match address and id") until the daemon sends MPTCP_PM_CMD_REMOVE for N.

Destroy no longer releases any entries. This includes the ones that
mptcp_pm_userspace_get_local_id() creates implicitly for incoming joins:

	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true, NULL);

These entries pile up for the lifetime of the connection unless the
daemon removes them, and the needs_id allocator can eventually return
-ENOSPC.

local_addr_used, exported via MPTCP_INFO, no longer goes down after a
destroy.

The series had to change its own userspace to cope. "selftests: mptcp:
userspace: clear local address entries" adds "pm_nl_ctl rem id 23" after
each destroy in userspace_pm.sh, because otherwise "the next subtests
cannot use the same address with another ID". "selftests: mptcp: join:
explicitly remove userspace pm addresses" adds explicit removals too.
As noted above, such a REMOVE sends no RM_ADDR for entries that were
never announced.

[Severity: Medium]
Can an entry stored with an explicit local port now block reuse of its
ID?

mptcp_pm_nl_subflow_create_doit() clears the port only for ID 0:

	/* The ID0 entry has no port: this one is only for the new subflow */
	if (!entry.addr.id)
		entry.addr.port = 0;

So for a non-zero ID N, the entry keeps the local port P1 that userspace
supplied. Before this patch the destroy path removed that entry, because
mptcp_userspace_pm_lookup_addr() prefers an exact address and port match.
Now the entry stays.

Suppose a later SUBFLOW_CREATE uses the same address X and the same ID N,
but a different local port P2 or no port. It goes through:

	addr_match = mptcp_addresses_equal(&e->addr, &entry->addr, true);
	...
	id_match = needs_id ? addr_match : e->addr.id == entry->addr.id;
	if (addr_match || id_match)
		break;

addr_match is false because the ports differ, while id_match is true.
The create therefore fails with -EINVAL.

The only way out is MPTCP_PM_CMD_REMOVE for N. That frees the entry but
sends no RM_ADDR, since the entry was never announced and no subflow uses
it. So the peer does not depend on anything in the retained entry. It
only stops the ID from being reused for the same IP with a different
source port, which is often ephemeral.

This destroy and create sequence worked before this patch.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e%40kernel.org
