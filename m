Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797766745;
	b=xXIBYOYZrJLny07gv4/7ZnM66HMEF12BjdILKQ6oMDxQh9/VVpTF5yyuoE7ZWmi8fR6B
	 QBsxZx/kWoqQ3oMqr8OckRbaiWnLqykag9kMdxTTYTQhFO2cIMFJYRc7n9UIKze8U4O1F
	 9VT9t7RtUi1cn5n7W0bktlOoW8guev2fMs+dP4wQZeTDbIa2n8qo0UF8yMG2MjfeTj/fw
	 n3zsUcyxCI5Wp2+7i9LOCZSx19vMnYvA6eAx0rkfItlUkLZg4n2I5mfoI7FYf3tL4fEIL
	 ilxX1N3AWf3/HZvjMPnQ0/3uxiyl4NiW9bc6mN2VfzKVqaIHiYa1r0XEOpsJbow4+dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766745;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=klAToZmeZ7KSppp9gPLnmy9l8q8dxUGjj/cC31oscrg=;
	b=UPjF0bBPdDk8y7PCC8WLnEoYQY+hE+NUDDuhluJGJibNctiICDm0c0cZAggg3uFx+zZ1
	 FNUoDMGzlwPl9IYjgu5H4DV9NXGVd1kBfbsMSj6IWALYsevFuseRT4Kku1m6ciXYX61FP
	 coucec2CSuxKreR0sZeCvBaU4gOfIvuQmrSXKFtSQR8szzovknmRHnsiH4V3BuOcKLq5h
	 rTTtsuB2R7f1QiSg0eC0Ss9df8ZykGTEgxqg7g3DAKQFYVjgpt9zp21KSHICW/yTNkzXl
	 tMQeSK+pM9lFyWPOoX2Dr98y1Aifo2pBJonkblGnkeUMdgq8Ksr7egpGXd5AO7+2HcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJcRAIGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEDB606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJcRAIGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B495C1F000E8;
	Sun, 20 Dec 2026 11:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766745;
	bh=klAToZmeZ7KSppp9gPLnmy9l8q8dxUGjj/cC31oscrg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WJcRAIGEJaafpWyRJtf1r2CiRQW+BJmvAkkmwo0HRpAEaN7b0WAioYjant/4OHLzx
	 CT4VGUymnJpkYEHSkQaIIVy26HmrrqiGqJRAfw78SVkumOSC6xJg3SlDUcsIWVC6w8
	 H6vSs5wIIDpU1gE7p2mrYYgPA3UnOTCbGKYNcjI1rfDo0FHgDRxmRpkX8kUPKL93Vm
	 FB852nSPbIz17KunA4uZCTgb8DMdA39okUTKgU/qHi9mUh25boSafUgd/fYikdn+tM
	 nh9Ynx1mJdgbwqdbOHHk0/B48h864QS0WzblmsmOBMMtdkohXWsKMopFVCaewN6BF6
	 If8KSpMMMfZZQ==
Subject: Re: [PATCH mptcp-next mptcp-net v6 10/15] mptcp: pm: userspace: keep
 known addr on connect error
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sun, 20 Dec 2026 11:39:04 +0000
Message-ID: <179776674428.3145.5494747481248482316@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-10-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-10-97023dab5c3e@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This is a race in mptcp_pm_nl_subflow_create_doit()
  (net/mptcp/pm_userspace.c).

--

mptcp: pm: userspace: keep known addr on connect error

When creating a new subflow fails, mptcp_pm_nl_subflow_create_doit()
used to always remove the local address entry, even if that entry
already existed. This patch adds an is_new output flag to
mptcp_userspace_pm_append_new_local_addr(). The entry is now removed on
connect error only if it was inserted for this subflow.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 4be69069339fc..a12ccdaee1cc2 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -401,7 +405,8 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (!entry.addr.id)
>  		entry.addr.port = 0;
>  
> -	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
> +	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
> +						       &is_new);
>  	if (err < 0) {
>  		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
>  				    "did not match address and id");
> @@ -419,9 +424,11 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (err) {
>  		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
>  
> -		spin_lock_bh(&msk->pm.lock);
> -		mptcp_userspace_pm_delete_local_addr(msk, &entry);
> -		spin_unlock_bh(&msk->pm.lock);
> +		if (is_new) {
> +			spin_lock_bh(&msk->pm.lock);
> +			mptcp_userspace_pm_delete_local_addr(msk, &entry);
> +			spin_unlock_bh(&msk->pm.lock);
> +		}

[Severity: Medium]
Is is_new still accurate by the time we get here?

is_new is set inside mptcp_userspace_pm_append_new_local_addr() while
msk->pm.lock is held. That lock is then dropped for the whole of
lock_sock() and __mptcp_subflow_connect().

In that window, a passive MP_JOIN for the same local address can find
the new entry from softirq context. That path takes only pm.lock:

subflow_check_req()
  subflow_token_join_request()
    mptcp_pm_get_local_id()
      mptcp_pm_userspace_get_local_id()

mptcp_pm_userspace_get_local_id() {
    ...
	spin_lock_bh(&msk->pm.lock);
	entry = mptcp_userspace_pm_lookup_addr(msk, &skc->addr);
	id = entry ? entry->addr.id : -1;
	spin_unlock_bh(&msk->pm.lock);
    ...
}

The wildcard port match in mptcp_userspace_pm_lookup_addr() also hits an
entry that was stored with port 0. The ID is then saved in
subflow_req->local_id. Later, subflow_syn_recv_sock() applies it to the
child with subflow_set_local_id() and does not look it up again.

Suppose __mptcp_subflow_connect() then fails synchronously, for example
with -ENOTCONN, a bind error, or a non-EINPROGRESS error from
kernel_connect(). This branch still sees is_new == true.
mptcp_userspace_pm_delete_local_addr() then does
list_del_rcu() + sock_kfree_s() on the entry. It does not check whether
anything else is now using it.

The joined subflow would then hold local ID N with no list entry.
MPTCP_PM_CMD_REMOVE for ID N would fail with -EINVAL and no RM_ADDR
could be sent, which is the symptom this patch is meant to fix. A later
ANNOUNCE or SUBFLOW_CREATE could also give ID N to a different address.

The commit message says:

  the entry still has to be removed: the other peer doesn't know
  this address ID

Would that still hold here? The peer would have received ID N in the
MP_JOIN SYN-ACK.

The old code had the same window, since it deleted the entry
unconditionally. However, this patch states that entries "used by
another subflow" are now kept, and an insert-time flag cannot ensure
that.

A later patch in the series, "mptcp: pm: userspace: keep addr on subflow
destroy", removes the refcount TODO in
mptcp_userspace_pm_delete_local_addr(). Its reasoning is that only
unused new entries reach this helper. Would this race still be open at
the end of the series?

Should the delete path check whether the entry is in use, perhaps with a
refcount or a check against existing subflows, rather than rely on
is_new alone?

>  	}
>  
>   create_err:

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e%40kernel.org
