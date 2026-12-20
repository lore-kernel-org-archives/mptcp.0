Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797766742;
	b=Ova1mgqRr/D0N9mRyp++f390ixj+f7JpZ62oCCdbc+fJ1TVY+eCV5aDPSA37PIvT2RQJ
	 Fl8ejuw069jgDV/7GlIm/rfjxbqc43OpYuop9NhD4eZRzlWmzE3CbVkTqmDdO6bl7sAi5
	 s+DGPo5ffo1dBTXRDYmkhHcyrqJMjYJEpH+LFrQvTunxu1qJASDFDlNZqtkuZrAv6mrov
	 joy/rnS35DIn89iTO0Up7DEQjZyeNnm1Vja0MzR2FLoBCim4z5sork67Ko22ymES0nGfl
	 etgWqJCoRdpODJhPC+k/4xFBOO5VCOnx+lP3WbSRp4j8Fa045uPTaukFjdgMGqGLgzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766742;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mNSL46AMoOkL97R93HWlYFwpiibIEJB6yrBDjMfyPN0=;
	b=rl0oM4pJjZBTQYqBtZuicC8hI8wLqrXNxdjGEYQbHND2mkCwMYLwZTWkBl6eJdM8oriY
	 r+7+bsjIEbqQcx0jm54oXkSzZsDmum2OuRO6gklx8NbgUujUDYkzu657N1XX607SfGHUS
	 YRFwsgbjNt1p6loYF8l9lyhmpbANToz4Qsm3RVVt9ulHovrP1rlTKENm4QrrKk3q+1IHf
	 jyI0LsELxreiW0lZDf2apg6yXjKtIbmweLQsX6xgavBqDyPHHOiGsHGcRuCl/HV+XN8vh
	 EqLGCJzgn9Ro6Z9Y/lFOS4vArHFTiFx7GFuNniuOjr0forEk7j5JoDQn5hZ5I5t6/bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sw8H66nZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DB9606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sw8H66nZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B2F11F000E4;
	Sun, 20 Dec 2026 11:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766742;
	bh=mNSL46AMoOkL97R93HWlYFwpiibIEJB6yrBDjMfyPN0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Sw8H66nZKH8/pZegvyho5XdLZUgxkdWLh/PP5wOQFiF/amNuHNPfprjMm0Z2mty2r
	 vuJB8ox0tZeuki+mMzksu4/3FranBq5lveJcX+9s7VHjwVPc1Ww5p6JSyeHUS1GfLB
	 lAxVi7JZCkSj3tkdcy7AyVHdyCBdLpuWJGL04pEiHRvaAKgqGSJz4NgWTxm+BjSkAj
	 9PYq+wh2TFChyHMH5tmloPJxx3Ou4tETpmOLgNVAR/+1OZu3HQ7MLH2RoAJZMLdEd3
	 tPphn67WDbcawo9uO+y3sGPkwBAGB0EDBK5hDFZbJa2DPEVINc6Pg8SVj5LcXsWhYV
	 eN6RRvugQ5tbQ==
Subject: Re: [PATCH mptcp-net v6 07/15] mptcp: pm: userspace: allow announcing
 ID0 addr
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sun, 20 Dec 2026 11:39:01 +0000
Message-ID: <179776674177.3145.6179600044361428925@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-7-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-7-97023dab5c3e@kernel.org>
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

- [Low] This patch removes the `addr_val.addr.id == 0` rejection from
  mptcp_pm_nl_announce_doit(), so MPTCP_PM_CMD_ANNOUNCE can now add an…

--

mptcp: pm: userspace: allow announcing ID0 addr

This patch removes the check that rejected ID 0 in
mptcp_pm_nl_announce_doit(). With it gone, a userspace PM daemon can
announce an address with ID 0, for example to re-announce the initial
address after it was deleted. It relies on the initial ID0 entry being in
the local address list, which an earlier patch in the series adds.

Link: https://datatracker.ietf.org/doc/html/rfc8684#section-3.4.1-13

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 927b7605c81d0..fa9ceecd0b3af 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -241,12 +241,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (err < 0)
>  		goto announce_err;
>
> -	if (addr_val.addr.id == 0) {
> -		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr id");
> -		err = -EINVAL;
> -		goto announce_err;
> -	}
> -

[Severity: Low]
Can this leave two ID 0 entries in userspace_pm_local_addr_list when the
daemon sends ANNOUNCE before the "created" event?

On the client side, the token is in the token hash from mptcp_connect().
User space can already read it through MPTCP_INFO or diag. The ID0 entry
is only added later, when mptcp_finish_connect() calls
mptcp_pm_new_connection() and then mptcp_pm_userspace_created().

In that window, mptcp_userspace_pm_append_new_local_addr() called with
needs_id=false finds no ID 0 entry. It takes the !addr_match && !id_match
branch and stores the announced address B with id 0:

		} else {
			id = entry->addr.id;
		}
		...
		list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);

Then mptcp_pm_userspace_created() adds the initial address A without
looking for an existing ID 0 entry:

	spin_lock_bh(&msk->pm.lock);
	list_add_tail_rcu(&entry->list, &msk->pm.userspace_pm_local_addr_list);

The list then holds both (B, 0) and (A, 0).

As far as I can tell, this has these effects:

mptcp_userspace_pm_lookup_addr_by_id(msk, 0) returns the first match, B.
So MPTCP_PM_CMD_GET_ADDR for id 0 reports B, and MPTCP_PM_CMD_REMOVE for
id 0 removes only B.

A later SUBFLOW_CREATE or ANNOUNCE with id 0 from the real initial
address A matches (B, 0) by id first. It exits the loop with addr_match
false and fails with -EINVAL "did not match address and id".

Both entries pass is_init_id0(), so neither shows up in the dump and
neither is counted in local_addr_used.

The commit message says:

    The same applies when there is no ID0 entry yet, because the daemon did
    not wait for the "created" event, or when its allocation failed, in
    memory pressure: the kernel cannot tell the difference with an entry
    that has been removed.

That holds when the ANNOUNCE is processed. It doesn't mention that the
"created" handler then adds a second, conflicting ID 0 entry, which can't
happen in the removed-entry case.

Could mptcp_pm_userspace_created() skip adding its entry, or replace the
existing one, when an ID 0 entry is already in the list?

>  	if (!(addr_val.flags & MPTCP_PM_ADDR_FLAG_SIGNAL)) {
>  		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr flags");
>  		err = -EINVAL;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e%40kernel.org
