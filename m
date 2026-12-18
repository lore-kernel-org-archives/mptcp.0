Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555444;
	b=NKEe6/6+tB/wqtBAidrHs6tGjFeUcsS+sEvF46++49DKcxgNwiVeGOID1QAkNaMOnN2I
	 j0/u/IdEoY0W4A4FZbfxmgdi1L5zeocqcv4f2Cicxb/bNJ57pD/ohFZsYXGS+7rRXeWYz
	 2djaotz+KtCB2sg8dQ33Rh/GiqndDTFUiTc5/eJDUk8EURFZgaApFwVLhoIa1vX/6cTw3
	 5NZ8m4p/FpyrydIDVveynQMd+V5hfyBbBxluwvFDJTHd0k7DjGOeEPBbON0Z7Uj5wiby4
	 rB6/eRuj+yi6nm19PMF2gWB4DCKFfAOc0gSPu7Ijkdvkf4nS/qXdlyAy28j8VCNaGIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555444;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TDmTSS6gDVEPjyDqRTJ0bo7gTiA9+/euiEW8H/f/Eps=;
	b=UG+w3F7XL1/oAisxnRLFz8YVVVZVLNz3ogm9pGveT1BrIHLw33czMSIR7tgemLMtmmSu
	 JVxpSqnj7FqVT8ZpF1Jj+k+s32vDBnGyU+3iU6LidSYfCh8NrdMFC5b1kkpgjdp7hdsTN
	 1lMZa5ARnQsUBWkDmDBW0XS1byMmxT6hJeWXNEmytyW3CHhHUzc9ZBOE4TsCmzkyllnlt
	 90DDTgi25L5Y+ibXkwQhHR1bZfcKRnE5Zsel2U+rUuqsR8j+GUNYkVQsgrQMDNV81Pf42
	 wlbgWCPjwgXafrLZyxSKqWqMBhF1c9qusIIvj8tJ+o2H+LgxVHLCyWpSWsGtqYuPyuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqF65BkV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFA3606A31D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 00:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqF65BkV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A2A51F000D9;
	Fri, 18 Dec 2026 00:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555444;
	bh=TDmTSS6gDVEPjyDqRTJ0bo7gTiA9+/euiEW8H/f/Eps=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KqF65BkVOa8eF6yRrs8YZNnvbjBWk8qXEbe/Zi7YJ5RUpJm79CGxxEymZs/DlSFdQ
	 qD7yN3HbNuZjnxxtL6tqK/oUJYh3xQYg63HG6njcK+fmOdyhWuEZPjgvd95pw7+V7K
	 Xrv3TMVTBxe1oQLh2GkcLO1ciBMznywgMLEFEsQM/OLLyAn4SqqRWRjVPAUaLokbDa
	 saCZ0yxGgARl81s4tw6SXUgtZmRMBSlTK7/08uXdI6W1pul0cbTO10A60EZZug2vu5
	 WM+G4kJ4oh1sRxyn7kFNvZrAEEvG89jQb74ecIeAQNgK1tkkfYLeqj3pL6KjxTAvhg
	 gfc1mRhXqIIvQ==
Subject: Re: [PATCH mptcp-net v5 02/12] mptcp: pm: userspace: properly handle
 the ID0 case
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 18 Dec 2026 00:57:23 +0000
Message-ID: <179755544390.3145.4217692621688167305@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-2-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-2-df1a58dd66f9@kernel.org>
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

- [Medium] mptcp: port 0 ID0 entry breaks explicit port matching on
  initial IP

--

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -713,6 +723,26 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
>  	return ret;
>  }
>  
> +/* Add the initial local address (ID0) to the local list: easier that way */
> +void mptcp_pm_userspace_created(struct mptcp_sock *msk, const struct sock *ssk)
> +{
> +	struct mptcp_pm_addr_entry *entry;
> +
> +	entry = sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);
> +	/* Fine not to handle the ID0 case in memory pressure */
> +	if (!entry)
> +		return;
> +
> +	memset(entry, 0, sizeof(*entry));
> +	mptcp_local_address((struct sock_common *)ssk, &entry->addr);
> +	entry->addr.port = 0; /* msk port */
> +
> +	spin_lock_bh(&msk->pm.lock);
> +	list_add_tail_rcu(&entry->list, &msk->pm.userspace_pm_local_addr_list);
> +	/* The initial address ID doesn't increment local_addr_used */
> +	spin_unlock_bh(&msk->pm.lock);
> +}
> +
>  static struct mptcp_pm_ops mptcp_pm_userspace = {
>  	.get_local_id		= mptcp_pm_userspace_get_local_id,
>  	.get_priority		= mptcp_pm_userspace_get_priority,

[Severity: Medium]
Storing the ID0 entry with port 0 relies on every caller of
mptcp_userspace_pm_append_new_local_addr() turning a local port equal
to the msk port into 0. Only mptcp_pm_userspace_get_local_id() does
that. mptcp_pm_nl_subflow_create_doit() and the announce path pass the
port parsed by mptcp_pm_parse_entry() unchanged, with needs_id ==
false.

With needs_id == false, addr_match compares ports strictly, but
id_match only compares IDs. A SUBFLOW_CREATE for the initial IP with
id 0 and an explicit local port P (including P == msk sport) reaches
this entry with addr_match == false and id_match == true. It then
breaks out of the loop and returns -EINVAL. Before this patch the same
request was accepted, because there was no ID0 entry in the list.

The reverse case is also wrong. An ANNOUNCE or SUBFLOW_CREATE for the
initial IP with port == msk sport and a non-zero id N matches neither
the address nor the ID. A second {N, initial IP, msk sport} entry is
then added next to the ID0 one.

mptcp_userspace_pm_lookup_addr() prefers an exact port match over the
port 0 wildcard. Later lookups for (initial IP, msk sport) from
mptcp_userspace_pm_set_flags(), mptcp_pm_userspace_get_priority() and
mptcp_userspace_pm_delete_local_addr() then return the ID N entry
instead of the ID0 one.

Should the Netlink callers turn port == msk sport into 0 before
calling mptcp_userspace_pm_append_new_local_addr(), as
mptcp_pm_userspace_get_local_id() already does? Or would you rather
handle this where the ID0 entry is matched? Rejecting a request that
used to work looks like a user-visible regression for userspace PM
daemons.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9%40kernel.org
