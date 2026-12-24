Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104673;
	b=RHmt2/cMxkg4M+cRhjTltqyHr8bOIAo0a/O0YlONSyaf7oKayDatcrj4xNbVyffkG3/M
	 mnol2towF2oB29LTH5YIZ6tzO55OBhxPkKPs8uICQ8dBSGqDRXxxpMFn3BXd9j7J+DQoT
	 9Bs/Pr8nMXmECmuoVj21B4Wx4/tbGokinQAAsIFpSnvqdIYOwXZTqCy4y5Jr7pnVQq0Hj
	 qSeJwCU6utl0uBsQcM0JoG5NPPaDHEMZ+Rzm2qcu3pHaxUKryaGmpMjH6G68ydJlDcdkp
	 F7bgUB9iC6d7ArtPAYA5SjRAMH/a02JCqOOsfxLfCryJgxxN9+/bH5v+T8Xors5trpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104673;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Hy5sMYRME9KQNV0+Jq3ZEn9zLf9HHv9TJeEEHcZCUw4=;
	b=TSbXaA9/YaGF2UJjaYSNxbsluD+V62RxBg/MWcfKXCcmxDj5D9Hw8whlO1AUx2ERMktA
	 DtpJkL1IiQVfK4dn1J1V57P0xBDM7nx5gsQoaiMfzx+TaHDbWYnkhsgn78Ws022+pWKjX
	 8Q+xVG84MkrIyAwrg4D6yolghcZ3MlqJ0ljpYNHvH5pdVPf/jOgiPU/4WaXCbr3fznael
	 AJLKTM7YDTtMACtyXLljOrIfr8PpzTu9q84vTocdaoMAtgAt9moS2H2kDEhqBq4Mx/Js2
	 dmmGmS40hYr01oPL5EaA2zfu0P6tpRIysqvOJajP6CbxgVU0IuY7A2sr6sc7bTMb/Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihnoZdxZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A47606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 09:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihnoZdxZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97661F000D9;
	Thu, 24 Dec 2026 09:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104672;
	bh=Hy5sMYRME9KQNV0+Jq3ZEn9zLf9HHv9TJeEEHcZCUw4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ihnoZdxZAPqc6ve5dtN7TKKThM+QEVS5oe2lHXlzUiWrOsMgYMmC+gS9VRt8sHFtQ
	 FTSw6iQ86BeLH/yxQ4+RGwFIHSrSk4/q3/1jK7/0fyoI4LDjxXQ3v5N7BukE/6ywsb
	 i0XlAIAgYzP+4TWwT1anjJkiWIdJh+k5D+PHLQSU1oqhDlTiaNV2tgGIs118ol7I8M
	 MBIEj7BACBJh4TLtb2ArPTU/R7j1eVI0R+HMzSqgRbwspFPCpDFJr0veJZvlUlXs7R
	 2+6IUglG47PVCxHwsFnyZapOP/qUyJ8WumviqalGHrBqBOi8IXDEIo9JHow3Krx2hM
	 MbcZqtZE003bg==
Subject: Re: [PATCH mptcp-net v8 06/16] mptcp: pm: userspace: no ID0 exception
 for RM_ADDR
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 09:31:12 +0000
Message-ID: <179810467226.3131.1153184846675847275@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-6-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-6-4fe2ae8655ec@kernel.org>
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

Critical: 0 · High: 0 · Medium: 4 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] MPTCP_PM_CMD_REMOVE for ID 0 can fail with -EINVAL while a
  live subflow uses local ID 0.
- [Medium] REMOVE for ID 0 can return success and drop the entry without
  sending RM_ADDR, although a live subflow uses local ID 0.
- [Medium] If an earlier RM_ADDR is still pending, REMOVE for ID 0 loses
  its RM_ADDR and can no longer be retried.
- [Medium] REMOVE for ID 0 can cancel an announcement that belongs to
  another ID.
- [Low] The comment in mptcp_pm_nl_remove_doit()
  (net/mptcp/pm_userspace.c) says the sk_omem_alloc adjustment matches…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_remove_doit() (net/mptcp/pm_userspace.c) unlinks a local…

--

mptcp: pm: userspace: no ID0 exception for RM_ADDR

This commit drops the dedicated helper used to remove ID 0 with the userspace
PM. The initial address is now in the local address list, so
MPTCP_PM_CMD_REMOVE handles ID 0 through the same path as any other ID.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index fd460e7385c42..b2f36daf16166 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -278,37 +278,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	return err;
>  }
>  
> -static int mptcp_userspace_pm_remove_id_zero_address(struct mptcp_sock *msk)
> -{

[ ... ]

> -	lock_sock(sk);
> -	mptcp_for_each_subflow(msk, subflow) {
> -		if (READ_ONCE(subflow->local_id) == 0) {
> -			has_id_0 = true;
> -			break;
> -		}
> -	}
> -	if (!has_id_0)
> -		goto remove_err;

[Severity: Medium]
Can removing ID 0 now return success without sending an RM_ADDR, while a live
subflow still uses local ID 0?

The removed helper checked subflow->local_id. The common path in
mptcp_userspace_pm_remove_addr_entry() compares addresses instead:

	if (mptcp_pm_announced_remove(msk, &entry->addr))
		anno_nr++;
	else if (!mptcp_pm_has_subflow_saddr(msk, &entry->addr))
		return;

The two checks differ when the ID0 entry holds the wildcard address:

  - MPTCP_PM_CMD_REMOVE with ID 0 unlinks the initial entry.

  - MPTCP_PM_CMD_SUBFLOW_CREATE with {0.0.0.0, id 0} is accepted, and stores
    {id 0, 0.0.0.0} in the list.

  - __mptcp_subflow_connect() defers the local ID for a wildcard address, and
    mptcp_pm_get_local_id() returns 0 if the route uses the initial address.

  - MPTCP_PM_CMD_REMOVE with ID 0 compares 0.0.0.0 with the real source
    address, finds no match and returns early.

mptcp_pm_nl_remove_doit() still sets err = 0 in this case, and a retry fails
with -EINVAL because the entry is gone.

The commit "mptcp: pm: userspace: properly handle the ID0 case" says that ID0
can no longer be used with 0.0.0.0, but this only seems to hold while an ID0
entry is in the list. The wildcard path also looks unchanged at the end of the
series.

> -
> -	list.ids[list.nr++] = 0;
> -
> -	spin_lock_bh(&msk->pm.lock);
> -	mptcp_pm_remove_addr(msk, &list);
> -	spin_unlock_bh(&msk->pm.lock);

[Severity: Medium]
What happens to the RM_ADDR for ID 0 if an earlier RM_ADDR is still pending?

mptcp_pm_remove_addr() drops the new request in that case:

	if (mptcp_pm_should_rm_signal(msk)) {
		MPTCP_ADD_STATS(sock_net((struct sock *)msk),
				MPTCP_MIB_RMADDRTXDROP, rm_list->nr);
		return -EINVAL;
	}

The removed helper ignored this return value too, but it did not consume any
state, so the daemon could send the command again.

With the common path, mptcp_pm_nl_remove_doit() unlinks the entry first, then
mptcp_userspace_pm_remove_addr_entry() ignores the error. Userspace gets a
success, no RM_ADDR is sent for ID 0, and a second attempt fails with -EINVAL
because the entry is gone.

This needs two remove commands close together, with the first signal still set
after its ACK. For example, a pending ADD_ADDR can take that ACK, or there may
not be enough option space left in mptcp_pm_rm_addr_signal().

The ignored return value already existed for the other IDs. Is losing the
retry for ID 0 expected? The sequence looks unchanged at the end of the
series.

> -
> -	err = 0;
> -
> -remove_err:
> -	release_sock(sk);
> -	return err;
> -}
> -
>  static void
>  mptcp_userspace_pm_remove_addr_entry(struct mptcp_sock *msk,
>  				     struct mptcp_pm_addr_entry *entry)

[Severity: Medium]
Could removing ID 0 now cancel an announcement that belongs to another ID?

This function now runs for ID 0 and calls mptcp_pm_announced_remove(). The
lookup behind it, mptcp_pm_announced_lookup(), compares the address and port,
but not the ID:

	list_for_each_entry(entry, &msk->pm.anno_list, list) {
		if (mptcp_addresses_equal(&entry->addr, addr, true))
			return entry;
	}

Suppose a daemon does not wait for the created event, and announces the
initial address A with ID 5 and no port. mptcp_pm_userspace_created() then
still adds {id 0, A, port 0}, because it only looks for an existing ID 0:

	if (mptcp_userspace_pm_lookup_addr_by_id(msk, 0))
		goto out;

Removing ID 0 would then delete the announcement made for ID 5, decrement
add_addr_signaled and send an RM_ADDR for ID 0.

A later removal of ID 5 finds no announcement, so its RM_ADDR is not sent
unless a subflow still uses A.

The window is limited to the time before the created event. Both checks look
unchanged at the end of the series.

> @@ -351,11 +320,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
>  
>  	sk = (struct sock *)msk;
>  
> -	if (id_val == 0) {
> -		err = mptcp_userspace_pm_remove_id_zero_address(msk);
> -		goto out;
> -	}
> -

[Severity: Medium]
Can MPTCP_PM_CMD_REMOVE with ID 0 now fail with -EINVAL while a live subflow
uses local ID 0?

mptcp_pm_nl_remove_doit() now needs an ID0 entry in the list, and the first
removal unlinks it. If the peer then opens a new MP_JOIN to the initial
address, mptcp_pm_get_local_id() returns before calling the PM callback, so no
entry is created again:

	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false))
		return 0;

The next removal of ID 0 then reports "address with id 0 not found", and no
RM_ADDR is sent. The removed helper would have sent one, because it looked at
subflow->local_id.

The commit message says:

    Once removed, the ID0 cannot be removed again, except if it has been
    added back by the userspace daemon in between.

It does not mention a new ID0 subflow created by the peer in between. Other
IDs also behave differently here: a new join to a removed non-initial address
goes through mptcp_pm_userspace_get_local_id(), which appends a new removable
entry.

At this commit, mptcp_pm_nl_announce_doit() rejects ID 0, so the daemon cannot
use an announcement to restore the entry. The later patch "mptcp: pm:
userspace: allow announcing ID0 addr" makes it possible to announce ID 0 and
then remove it, at the cost of an extra ADD_ADDR.

Should this case be handled without relying on that workaround?

>  	lock_sock(sk);
>  
>  	spin_lock_bh(&msk->pm.lock);

[Severity: Medium]
This isn't a bug introduced by this patch, but should local_addr_used be
decremented when mptcp_pm_nl_remove_doit() unlinks the entry a bit further
down?

	list_del_rcu(&match->list);
	spin_unlock_bh(&msk->pm.lock);

mptcp_userspace_pm_append_new_local_addr() increments the counter for every
entry except the initial ID0:

	if (!is_init_id0(e))
		msk->pm.local_addr_used++;

The value exported as mptcpi_local_addr_used then stays inflated after each
removal of a counted entry.

This appears to be fixed later in the series by "mptcp: pm: userspace:
decrement local_addr_used when remove".

[Severity: Low]
This isn't a functional problem, but is the comment at the end of
mptcp_pm_nl_remove_doit() still accurate?

	/* Adjust sk_omem_alloc like sock_kfree_s() does, to match
	 * with allocation of this memory by sock_kmemdup()
	 */

The initial ID0 entry now goes through this path as well, and
mptcp_pm_userspace_created() allocates it with sock_kmalloc():

	entry = sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);

The accounting itself is correct, since both helpers charge sk_omem_alloc by
the same amount. Could the comment refer to socket option memory in general
instead?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec%40kernel.org
