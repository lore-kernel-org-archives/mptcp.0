Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696991;
	b=teLlmBcUZHlQPIeBNqNCzfTWsi7t9G94OU51OR5SZZJkLt7bVVWG1sBnfZ3d7zF0MD8f
	 NuvV2gaHuwJjUFY8U67kEBjz8ApV6LRU0xEx4Xnc3AiHl16WGx1OHTTVjLwD043zsVtWp
	 W7LBcJMjj8TumWMpNU5nOTjqFDfqteydnlK4BISH5e2VPBoufGjpRVWTSdRNUO8S9epTA
	 1FgqXCc7t05lCS+XtMlCGLzAPE1FcA4BLpridgKZJYskm9WY5fHKrqOC4DIkKX6CrfGx2
	 HGSF+DnWfS+zQ8YN64UGZrTrUhZDGuAbVOVJuN1GwFcd/bH1mFJf8SUanNTmJN/Zt8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696991;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5DltrDY28Ap540ghyCEV5mAhwZ5gIByVyk9DRJXQpZ8=;
	b=KQdaIntU8kU5bElwqSU2PYH0aCK5pLVoHZm6ghzeEM6PHtYp9e3Iw9XKiUR3XwjTaK6T
	 oY9inz2Bhko3LNy8DIzFw1SwvBXfD9waTfchTug/uMO6eMR2CZKE8XecaX/WBci5y4u4N
	 rcHoWaz/53r+7Xt0mZveIRxy32IeYYahOE3VEQ87rB9pUJiJqgqBngQBRwQoLJ/u+d7Wq
	 WHTgZY7dxH7zIBv/oWFAz1ndi4c41fnJozloOmN9SUw1mIAad3s7LZHMEuotbM6ocY6Hn
	 P7g8mXCMS5VGlkNw8UgsVZyIscHHMv7o19Ci6WY6yTL3u945BZELJTBdtIRfNpu3Hyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITjdmDp2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70194606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 06:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITjdmDp2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A20A1F000DA;
	Thu, 31 Dec 2026 06:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696991;
	bh=5DltrDY28Ap540ghyCEV5mAhwZ5gIByVyk9DRJXQpZ8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ITjdmDp2yta296WFVEKmbLtmL+1N2G4y90aWwv4RfoLh9ZGtPEzQG+NrInuufmv6E
	 oqSs0SIBnuMlezaRrxv4lgqc9CZenqFIiUsrzmiSwqJjW+y9Sx/bzOf09faMZi6pW/
	 OC8RCuexlagIbEt0mhHMPHWwwg5vzawqsJ6ZO/lZW4LazxQwHuC5DHBV06WMq+lWsM
	 EVmVHo4B0P5WD9Hb04OwWlYo3CvIy7lMcJTBW6Pob2oO9rALoIQwsAJm9MxfWb1tfd
	 SmOTO/TRwVKzw//vaMh33tBvqM02iCBk+4xURxs56baQ2rUuBqq535C34bT2Ll/Nq2
	 P2H0Gcy4scU1A==
Subject: Re: [PATCH mptcp-next mptcp-net v10 09/19] mptcp: pm: userspace: no
 cmd after a disconnect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 31 Dec 2026 06:03:10 +0000
Message-ID: <179869699070.3131.8847103591586392312@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-9-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-9-446ff86ebfbd@kernel.org>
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

- [Low] The new check in mptcp_userspace_pm_lock_sock()
  (net/mptcp/pm_userspace.c:235) only tests `nla_get_u32(token) ==…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but when
  __mptcp_subflow_connect() fails, mptcp_pm_nl_subflow_create_doit()…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_announce_doit() (net/mptcp/pm_userspace.c:294-302) sets…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_userspace_pm_set_flags() (net/mptcp/pm_userspace.c:651-661)…
- [Medium] This problem wasn't introduced by this patch, but the
  userspace PM counters are unbalanced at this commit.
- [Low] This problem wasn't introduced by this patch, but the get-addr
  operation in Documentation/netlink/specs/mptcp_pm.yaml declares no…
- [Low] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_get_addr_doit() (net/mptcp/pm_netlink.c:208) replaces any…

--

mptcp: pm: userspace: no cmd after a disconnect

This commit adds mptcp_userspace_pm_lock_sock(), which takes the msk lock and
then checks that the token from the netlink request still matches the one of
the msk. All the userspace PM commands now use it, so that a command sent for
one connection is not applied to the next one using the same socket. The lock
is also taken before modifying the list of local addresses.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 198d6bddf8ba7..edc68371edf83 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -224,6 +224,22 @@ static struct mptcp_sock *mptcp_userspace_pm_get_sock(const struct genl_info *in
>  	return msk;
>  }
>  
> +/* Only if not disconnected in the meantime: not for the next connection */
> +static bool mptcp_userspace_pm_lock_sock(struct mptcp_sock *msk,
> +					 const struct genl_info *info)
> +{
> +	struct nlattr *token = info->attrs[MPTCP_PM_ATTR_TOKEN];
> +	struct sock *sk = (struct sock *)msk;
> +
> +	lock_sock(sk);
> +	if (nla_get_u32(token) == msk->token)
> +		return true;

[Severity: Low]
Can this check in mptcp_userspace_pm_lock_sock() pass on a disconnected msk
when the request carries token 0?

mptcp_token_destroy() in net/mptcp/token.c sets the token to 0 after the
unhash:

	WRITE_ONCE(msk->token, 0);

and mptcp_token_get_sock() does not reject token 0 in this tree. If the real
token of the msk maps to bucket 0, is this sequence possible?

CPU0 (command with token 0)         CPU1 (disconnect)
mptcp_token_get_sock()
  RCU reader is on the msk
                                    mptcp_token_destroy()
                                      unhash the msk
                                      msk->token = 0
  msk->token == 0
  take a reference
  msk->token == 0 again
  return msk
                                    mptcp_pm_data_reset()
                                      clears pm.status
mptcp_userspace_pm_lock_sock()
  0 == 0, return true

MPTCP_PM_DESTROYING is cleared with pm.status, so the checks on this bit would
not stop the command either. With MPTCP_PM_CMD_ANNOUNCE, the local address
entry, the announcement entry and the addr_signal bit would then be left on
the disconnected msk, and could be used by its next connection.

The note below the commit message says that token 0 is refused by "mptcp:
reject token 0 in mptcp_token_get_sock()" in another series, but that change
is not present here, nor at the end of this series.

Would it make sense to also reject a zero token in this helper, or in
mptcp_userspace_pm_get_sock(), so that this fix is self-contained, including
for the stable backports?

> +
> +	release_sock(sk);
> +	NL_SET_ERR_MSG_ATTR(info->extack, token, "invalid token");
> +	return false;
> +}

[ ... ]

> @@ -278,9 +298,11 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	}
>  
>  	spin_unlock_bh(&msk->pm.lock);
> -	release_sock(sk);
>  
>  	err = 0;

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but should
mptcp_pm_nl_announce_doit() in net/mptcp/pm_userspace.c return an error when
mptcp_pm_announced_alloc() returns false?

	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {
		msk->pm.add_addr_signaled++;
		mptcp_pm_announce_addr(msk, &addr_val.addr, false);
		mptcp_pm_addr_send_ack(msk);
	}

If the GFP_ATOMIC allocation in mptcp_pm_announced_alloc() fails, this block
is skipped and err is set to 0. No ADD_ADDR is scheduled, the local address
entry stays in the list, and userspace is told that the command succeeded.

The return value of mptcp_pm_announce_addr() is also ignored when a signal is
already pending. That case looks milder: the announcement entry exists, and
its timer retries the ADD_ADDR when the timeout is not zero.

> +release_sock:
> +	release_sock(sk);
> +
>   announce_err:
>  	sock_put(sk);
>  	return err;
> @@ -328,7 +350,10 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
>  
>  	sk = (struct sock *)msk;
>  
> -	lock_sock(sk);
> +	if (!mptcp_userspace_pm_lock_sock(msk, info)) {
> +		sock_put(sk);
> +		return err;
> +	}
>  
>  	spin_lock_bh(&msk->pm.lock);
>  	match = mptcp_userspace_pm_lookup_addr_by_id(msk, id_val);

[Severity: Medium]
This isn't a bug introduced by this patch, but are local_addr_used and
add_addr_signaled unbalanced in net/mptcp/pm_userspace.c at this point?

mptcp_userspace_pm_append_new_local_addr() increments local_addr_used for a
new entry other than the initial ID0, but mptcp_pm_nl_remove_doit() only
unlinks the entry, without the matching decrement:

	list_del_rcu(&match->list);
	spin_unlock_bh(&msk->pm.lock);

For add_addr_signaled, mptcp_pm_announced_alloc() also returns true when an
existing announcement entry is reused. Announcing the same address twice in
mptcp_pm_nl_announce_doit() then increments the counter twice, while the
removal subtracts only one.

Both u8 counters are exported via MPTCP_INFO, and can stay non-zero with no
addresses left.

This appears to be fixed later in this series by "mptcp: pm: userspace:
decrement local_addr_used when remove" and "mptcp: pm: count re-announced addr
only once".

[ ... ]

> @@ -413,21 +438,23 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)

[ ... ]

> -	lock_sock(sk);
>  	err = __mptcp_subflow_connect(sk, &local, &addr_r);
> -	release_sock(sk);
> -
>  	if (err) {
>  		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
>  
> @@ -436,6 +463,9 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  		spin_unlock_bh(&msk->pm.lock);
>  	}

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can this error
path in mptcp_pm_nl_subflow_create_doit() (net/mptcp/pm_userspace.c) free an
entry owned by an earlier command?

mptcp_userspace_pm_append_new_local_addr() returns success both for a new
entry and for an existing one matching the address and the ID:

	} else if (addr_match && id_match) {
		ret = entry->addr.id;
	}

When __mptcp_subflow_connect() then fails, the entry is deleted in both cases:

	mptcp_userspace_pm_delete_local_addr(msk, &entry);

An address registered by a previous announce or subflow-create command would
be lost. A later MPTCP_PM_CMD_REMOVE for this ID then fails, and no RM_ADDR is
sent.

In the other direction, a newly added ID0 entry is never rolled back, because
mptcp_userspace_pm_delete_local_addr() returns early for it:

	if (is_init_id0(entry))
		return 0;

Both cases appear to be fixed later in this series, by "mptcp: pm: userspace:
keep known addr on connect error" and "mptcp: pm: userspace: keep addr on
subflow destroy".

[ ... ]

> @@ -619,7 +658,6 @@ int mptcp_userspace_pm_set_flags(struct mptcp_pm_addr_entry *local,
>  	}
>  	spin_unlock_bh(&msk->pm.lock);
>  
> -	lock_sock(sk);
>  	ret = mptcp_pm_mp_prio_send_ack(msk, &local->addr, &rem, bkup);

[Severity: Medium]
This isn't a bug introduced by this patch, but should the backup flag be
restored in mptcp_userspace_pm_set_flags() (net/mptcp/pm_userspace.c) when
mptcp_pm_mp_prio_send_ack() fails?

The flag of the local entry is changed just before this call:

	if (bkup)
		entry->flags |= MPTCP_PM_ADDR_FLAG_BACKUP;
	else
		entry->flags &= ~MPTCP_PM_ADDR_FLAG_BACKUP;

If the local address is in the list, but no active subflow matches the
requested local and remote addresses, the command returns -EINVAL with
"subflow not found" and the entry keeps the new flag.

The new value is then visible via MPTCP_PM_CMD_GET_ADDR, and it is used by
mptcp_pm_userspace_get_priority() for later subflows.

>  	release_sock(sk);
>  
> @@ -654,7 +692,9 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
>  
>  	sk = (struct sock *)msk;
>  
> -	lock_sock(sk);
> +	if (!mptcp_userspace_pm_lock_sock(msk, info))
> +		goto out;
> +

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but should the
dump of get-addr in Documentation/netlink/specs/mptcp_pm.yaml list the token
as a request attribute?

The spec only has a reply section for the dump:

      dump:
        reply:
          attributes:
            - addr

while mptcp_pm_dump_addr() in net/mptcp/pm_netlink.c reads the token from the
dump request to select the per-connection dump:

	if (info->attrs[MPTCP_PM_ATTR_TOKEN])
		return mptcp_userspace_pm_dump_addr(msg, cb);

The policy shared by the doit and the dumpit already accepts this attribute,
so only the spec looks incomplete.

[ ... ]

> @@ -687,7 +728,9 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
>  
>  	sk = (struct sock *)msk;
>  
> -	lock_sock(sk);
> +	if (!mptcp_userspace_pm_lock_sock(msk, info))
> +		goto out;
> +

[Severity: Low]
This isn't a bug introduced by this patch, but is the "invalid token" extack
lost when this new check fails in mptcp_userspace_pm_get_addr()?

The caller, mptcp_pm_nl_get_addr_doit() in net/mptcp/pm_netlink.c, replaces
the message and the bad attribute on any error:

	ret = mptcp_pm_get_addr(addr.addr.id, &addr, info);
	if (ret) {
		NL_SET_ERR_MSG_ATTR(info->extack, attr, "address not found");
		goto fail;
	}

If the connection is disconnected between mptcp_userspace_pm_get_sock() and
lock_sock(), userspace gets -EINVAL with "address not found" on the address
attribute, and cannot tell a stale connection from a missing address ID.

The errors set by mptcp_userspace_pm_get_sock() were already overwritten in
the same way before this patch.

>  	spin_lock_bh(&msk->pm.lock);
>  	entry = mptcp_userspace_pm_lookup_addr_by_id(msk, id);
>  	if (entry) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd%40kernel.org
