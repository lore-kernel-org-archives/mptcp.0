Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555446;
	b=wKpUmGJmHdoLRo26XdDD05fcklsGqgZy9o4D6R/gr31BZoRNEijU1NbDjljZDPgBiGum
	 8UQ4KxMlSsy3eYnuFy/zuFngz3Kr1Uk2fHTqahYd7jT6Ia4Tcfko8SwaEY2f3/e2Ixzt6
	 yx2js9p+1oCCGj5Q62NMK3MbIyy/+/2mg2deeVe3RTIHspsZeHALTOcjaR+TgjoDzLlBX
	 HajLZ5IT/NaKMIJGpGYVfZlkxGw9pTZy+9EDr/9NL6MsUtss0owbI/YF6mOIIzzqrw76n
	 e51KOmD6G6UiKkwYIUMSgS0BUAPDjg91kfkAxYbdlx2D1BcNNkRJQNPKddmzodNC9Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555446;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JQkGURi1d0wLh4OHzcMtPrCU04iBKqO4egXWSOXJYeI=;
	b=Igznr8FK1jAmMVkwtjzLJK9xGq2fiTBCs3SP0nLexV9kLnwmhjX+OSXd2uy2F6QNGXPG
	 j2z3jaYYMBYTTPO7aswKmwzBwkzhwe8vznWoZH7fRXlbZ6C8wDE5lB2/4WbzpQYiBAH5d
	 wpsNecP8DQaodGdgIgYR5s0oYSN+eHCUMuVlPf2eEXebUsa8arBaESFLU21lB8J9U/Rj3
	 zPF4egVjewb2XriOtIbtkmWs8jaLQgSAwIX9pIzK9gAhqnv/z1t+lrj46yUzmNLTcZLU7
	 7Fvl8DrFTDYwzvFF2TcJ/tub6Pxwv3qOqXdW7y1spnoGyVf4E+S0hxGeoWIWkXl3CkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfCgi66x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEA0606A31D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 00:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfCgi66x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25E681F000D9;
	Fri, 18 Dec 2026 00:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555446;
	bh=JQkGURi1d0wLh4OHzcMtPrCU04iBKqO4egXWSOXJYeI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EfCgi66x2yF1fkPlfq8AuACKJOI0u/XAlqL+nIbBJ4ZwSxjlPiSFMXrcZhAOTvgI2
	 TE8IUw1WCXFNIwzErsHDeMHQaISiUIUeabrEJVEZcnEtv25maTzKuJvTpgoRJW9vnl
	 TNxX6dc+fIjFlaIHvoD8QxEZzOAf/xDq8FJhjIA5GiLXzsMYBGSxzdqgnGrQduXEOd
	 HlEPjBP3NPJGh+9c03ERQUqUtP7sFWBowlq1P9rrb4Vi232auSfXpEjVOhstSjboQS
	 5L2qXz9Xloi9TBcE403hIbjvb8IU+OAmugT/+6taGi8cPm2wc1OsKu9l/HXvSHFvf0
	 Vc9/1GYOos7xQ==
Subject: Re: [PATCH mptcp-net v5 05/12] mptcp: pm: userspace: ID0 is not part
 of local_addr_used
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 18 Dec 2026 00:57:25 +0000
Message-ID: <179755544570.3145.3830719836574369515@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-5-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-5-df1a58dd66f9@kernel.org>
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

- [Low] The new comment in mptcp_userspace_pm_append_new_local_addr()
  (net/mptcp/pm_userspace.c:108) says "ID0 is not counted, like with the…

--

mptcp: pm: userspace: ID0 is not part of local_addr_used

With this patch, the userspace PM no longer counts ID0 entries in
msk->pm.local_addr_used, in line with the in-kernel PM. The initial ID0
entry was already not counted. Now an ID0 entry that is added later, for
example by a subflow creation when the initial entry is missing, does not
increment the counter either.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 109e3df2eca3f..4811de67b3b13 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -105,7 +105,9 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
>  
>  		e->addr.id = id;
>  		list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
> -		msk->pm.local_addr_used++;
> +		/* ID0 is not counted, like with the in-kernel PM */
> +		if (!is_init_id0(e))
> +			msk->pm.local_addr_used++;

[Severity: Low]
Is the new comment, and the matching sentence in the commit message,
broader than what the code does?

is_init_id0() also checks the port:

net/mptcp/pm_userspace.c:is_init_id0() {
	return entry->addr.id == 0 && entry->addr.port == 0;
}

So an entry with id 0 and a non-zero local port still increments
msk->pm.local_addr_used.

The in-kernel PM, which the comment cites, skips ID 0 based on the ID
alone:

net/mptcp/pm_kernel.c:
		/* local_addr_used is not decr for ID 0 */
		if (local.addr.id)
			msk->pm.local_addr_used++;

and in __mark_subflow_endp_available():

	    id && !WARN_ON_ONCE(msk->pm.local_addr_used == 0))
		msk->pm.local_addr_used--;

This can happen when the initial ID0 entry is missing. At this commit,
that is the case if the GFP_ATOMIC allocation in
mptcp_pm_userspace_created() fails. Later in the series it is also the
case after MPTCP_PM_CMD_REMOVE with id 0.

After that, MPTCP_PM_CMD_SUBFLOW_CREATE with id 0 and an explicit
MPTCP_PM_ADDR_ATTR_PORT, which mptcp_pm_parse_entry() parses, adds an
{id 0, port P} entry that is counted. MPTCP_PM_CMD_ANNOUNCE does the same
once "mptcp: pm: userspace: allow announcing ID0 addr" is applied. The
value is then reported to userspace as mptcpi_local_addr_used.

The counter itself stays balanced. mptcp_userspace_pm_delete_local_addr()
returns early for is_init_id0() entries before it decrements. Also, the
earlier patch "mptcp: pm: userspace: don't dump initial ID0" deliberately
treats only ID0 entries without a port as the initial address.

So this looks like a wording mismatch more than a leak, and it is still
present at the end of the series. Should the comment and commit message
say that only the initial ID0 entry (id 0 without a specific port) is
excluded?

>  		ret = e->addr.id;
>  	} else if (addr_match && id_match) {
>  		ret = entry->addr.id;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9%40kernel.org
