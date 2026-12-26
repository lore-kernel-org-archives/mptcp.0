Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249025;
	b=zng4vTmls2KaRhG4WjjkfvLVDGzWO2Igmv4OIgkwluYYLM1UWukDaDHl4akywsA/Xrp5
	 Ow40AzAPP0O7btiuM+R2Lpv0lG16lA42dSutrO0DcDT1spR8LC8u2ANxguH3MdU6u998+
	 PgIRF2g6EA+AlpnV+jMz+raXOn8uvoCICRletUghbNc5F3L1/rVSOZxrDVe/CeuH1hBdQ
	 /Xd67+PKpmkGGGkcN72C8OVjwqVaIeB3zEDFCRauO1cY278WbXJLM7VT3PD37gPXebyz5
	 W1ILAXJQMQ/hsidyMJBFIW/6D+Ifq5URs5nq3P0Uk9+zopwgBzf646XqlCMcCs+lUpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249025;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=t+m0HkxVr/vzQy+lsqnodRO4CXYfvHBYu8f+wMZrCSA=;
	b=bc6CYJCDATjN46w1wxpGCwK45Wk2Gd5WAW36KSAXsEyWY4mm/1VDmY5QQAtkosP/h+8m
	 hthxCcCjYHVmXIMpidtF32QeZYXTGiGUxuqD1KBCJnEtAqbGXkMeUujQsZXgza3WtUaXz
	 SbghIWdU2hf8vkFrZwKHoZ+cDN0OdphlV+sbewJ4QQoG7CWNU3Mr4i/XT0smPuyfvl44S
	 fbDnHzrh5o8pShCX9YrzKTwUqbws/gmCvvGFKbpKJD9KSZUL0Y3n3oE6KDlNk7TKs5/5x
	 BUMfkZ/gTaZ7DzMobEjxEWteuTiph+YlRWknISacmsQJVw8jMf3owqRsifEPSwLUMxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcVDDfkV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0530A606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcVDDfkV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38411F000D9;
	Sat, 26 Dec 2026 01:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249024;
	bh=t+m0HkxVr/vzQy+lsqnodRO4CXYfvHBYu8f+wMZrCSA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PcVDDfkVz4zHWcp2Ut6Vls4FRnUtmAugSzlkzmeVYFsS2ungH9Owr4Oai01wwsX5Z
	 +16egakOsVuhxkbsR0vCLyVuyZ4fgmwlcK9MxNA8qjWZgw0EIjbOScRC5p8CqaAJSm
	 MS5iRjENnK+8Fu92LE+svo4BaPVVcUiXO68uRTKX3mc35kH9njBTYyP4M4CduX57GK
	 m+cPEK+1mJd38BuKgapc3bUT7RBmyWgylmQ0mwSQ2ZTQEX0F6TvzABXK5x8pQYS/Ye
	 mtve4hiF+CCJqwogCxI9GegIHgVeyG5+G0etv3nnXrB7onWwWepqsOwy9sdLF6ZEO9
	 sPKpvQb9e0qTQ==
Subject: Re: [PATCH mptcp-net v9 05/19] mptcp: pm: userspace: ID0 is not part
 of local_addr_used
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:04 +0000
Message-ID: <179824902423.3131.8060798606497286725@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-5-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-5-b2d3d2611e5b@kernel.org>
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

- [Medium] mptcp_pm_userspace_add_id0() in net/mptcp/pm_userspace.c can
  now leave ID 0 unreserved for the whole connection.

--

mptcp: pm: userspace: ID0 is not part of local_addr_used

This commit stops counting the port-less ID0 entry in the userspace PM's
local_addr_used counter, similar to the in-kernel PM. It also switches
mptcp_pm_userspace_add_id0() to the common append helper, so the initial
address is no longer added a second time when the daemon has already added it
with another ID.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 786aacecfc820..35bcbd2deef78 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -105,7 +105,9 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
>  
>  		e->addr.id = id;
>  		list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
> -		msk->pm.local_addr_used++;
> +		/* The initial ID0 is not counted, like with the in-kernel PM */
> +		if (!is_init_id0(e))
> +			msk->pm.local_addr_used++;
>  		ret = e->addr.id;
>  	} else if (addr_match && id_match) {
>  		ret = entry->addr.id;
> @@ -728,28 +730,13 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
>  /* Add the initial local address (ID0) to the local list: easier that way */
>  void mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk)
>  {

[ ... ]

> +	struct mptcp_pm_addr_entry entry = { 0 };
>  
> -	/* The initial address ID doesn't increment local_addr_used */
> -	list_add_tail_rcu(&entry->list, &msk->pm.userspace_pm_local_addr_list);
> +	mptcp_local_address((struct sock_common *)ssk, &entry.addr);
> +	entry.addr.port = 0; /* msk port */
>  
> -out:
> -	spin_unlock_bh(&msk->pm.lock);
> +	/* Errors are fine: already added by the daemon, or no memory */
> +	mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);

[Severity: Medium]
Can ignoring the error from mptcp_userspace_pm_append_new_local_addr() here,
in mptcp_pm_userspace_add_id0() in net/mptcp/pm_userspace.c, leave ID 0
unreserved, so that a different address can take it later?

The case in question is a daemon announcing the initial local address A,
without a port and with a non-zero ID such as 5, after mptcp_connect() has
hashed the token but before mptcp_pm_new_connection() runs:

mptcp_pm_nl_announce_doit()
    list: {A, id 5, port 0}

mptcp_pm_new_connection()
  mptcp_pm_userspace_add_id0()
    mptcp_userspace_pm_append_new_local_addr({A, id 0, port 0})
      addr_match = true, id_match = false
      returns -EINVAL, ignored, no ID0 entry added

If the daemon then sends MPTCP_PM_CMD_SUBFLOW_CREATE with ID 0 and another
local address B, nothing in the list matches:

mptcp_pm_nl_subflow_create_doit()
  mptcp_userspace_pm_append_new_local_addr({B, id 0, port 0})
    compared with {A, id 5} only, so the entry is added
  __mptcp_subflow_connect()
    MP_JOIN sent from B with address ID 0

Would the initial subflow from A and the new one from B then both use address
ID 0? Before this patch, {A, id 0} was added next to {A, id 5}, and the same
request failed with -EINVAL.

is_init_id0() only looks at the ID and the port:

	return entry->addr.id == 0 && entry->addr.port == 0;

So B would also be treated as the initial address: not counted in
local_addr_used, and skipped by mptcp_userspace_pm_dump_addr().

Looking at the rest of the series, a new entry is later removed after a
connect error, but the sequence above still seems possible at the end. Once
ID0 is handled like the other IDs for RM_ADDR, removing ID 0 to drop B would
send an RM_ADDR for ID 0, which refers to both subflows.

The commit message of "mptcp: pm: userspace: allow announcing ID0 addr" says
that, without an ID0 entry, the choice of the address for ID 0 is left to the
daemon, so maybe this is intended. But "selftests: mptcp: join: new ID0
subflow from the right IP" says no other address can get ID 0 while the
initial one is in use.

Could ID 0 be refused when the address is not the initial one of the msk and
that initial address is still in use, or could is_init_id0() also compare the
address?

>  }
>  
>  static struct mptcp_pm_ops mptcp_pm_userspace = {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
