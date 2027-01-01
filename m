Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802248;
	b=IdnJ2nCXcojwB/WXeHI3yXhPeSaA0gKfUtmON6wfkK1O5GKYEydVs9mvthP79lYB/hzD
	 w+Nd3r9RHseTcnCdIOIV8p9pM0RukVuG1uarBQwtbJNtHfJv8Nx7V/X8kNAapsbTg3Ra9
	 SznG5Pc5JPY4PQ9PnqCZL0Kc5M41y8V8eoq3QKqJrX2NTdhco9ZK5FXpGUL12Ya9oxnsQ
	 SPN4OspS3QOLHtVIeBVW0V9iZFRyPH4lQFfU1yozSz2Yrtrnrlnui8uk+Ep23aHsO/5L/
	 hVz/OolMTLHv0Z2btgh+JD2beHwkJ2Dmvdj6H421IjWsBLnOlg3R8kCGZ/H4AgQ9MjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802248;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=f37K/RIPHa8ST4GilInfS3TbKUBotwdaWsdjLTS/7ww=;
	b=iEpsevO4PXOD7LCrXShwkuJrjkI3MS76UZaD/zl/9o2oGgZa/zmVgfa78P3I+/wkO6Uy
	 pk8frmHTomCp7MxgzIUciJH8jNNWwsdMncaWSzWX5EpGlUNRd6vv46cYK2BucRO9Z3Ei9
	 tj+q0Uzt4HOYZW9i9JzD9KQEwP7MRkctzgSONJP3Pho6R6UhbgijTy6YJoZsIOwZ0uDXw
	 ZCTyG59F0UCJy0zW9nc/SQLlANiaAu+ZfXbd2E90hrJkpPnmCfrfdD57zlUNXCXV2vBBl
	 uUykBmQtrk1EAJ8uoQ8yNp/U0ArIhA4xUw+98LIe9sqvq+076aDFMpA+6l40GRzed/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bwpa3cEM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED67F606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bwpa3cEM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 958EE1F000D3;
	Fri,  1 Jan 2027 11:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802247;
	bh=f37K/RIPHa8ST4GilInfS3TbKUBotwdaWsdjLTS/7ww=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Bwpa3cEM6nVhF2Eizenr0+xQ2PaW+v5qBVoPvYags/8nXXJEMLPQsZPAkMUUmL0aM
	 eMDPmbjJIyfo/4fpnW8+SjURVMV0a7xxKMJlSHVB4Ig0nKQItrsUPsF0pd/JU4IYmS
	 6dFc+ieoQIrcIcGz6sXLC+2Hyjo9YEY1LPLn6R3LbxSOrpDltDl3Zpb7dvj/aBZ+sc
	 EpFH3B9oMTegtl6DUZi7S+tpOAPzSoJ449UfcOOr8YDfT7Ei73j3lbbE6/vsPuddBM
	 uYj3igf/T+z7B0hllgl2ZsIE8UkpMtXOu0QdQtJf5kOqeg2N10qqyKMNiUGAHaJLpV
	 TYdwrJTPbDqOA==
Subject: Re: [PATCH mptcp-net v11 05/21] mptcp: pm: userspace: ID0 is not part
 of local_addr_used
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:27 +0000
Message-ID: <179880224718.3131.2789666792994827476@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-5-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-5-22f201fcdea3@kernel.org>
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

- [Low] mptcp_pm_userspace_add_id0() (net/mptcp/pm_userspace.c:735-744)
  now adds the initial address through…

--

mptcp: pm: userspace: ID0 is not part of local_addr_used

This commit stops counting the ID0 entry without a port in the
local_addr_used counter, similar to the in-kernel PM. It also adds the
initial ID0 entry with the same helper as the other entries, so the initial
address is not added twice if the userspace daemon already added it with
another ID.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 4f6471e061336..959b53a90b5ad 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -114,7 +114,9 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
>  
>  		e->addr.id = id;
>  		list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
> -		msk->pm.local_addr_used++;
> +		/* The initial ID0 is not counted, like with the in-kernel PM */
> +		if (!is_init_id0(e))
> +			msk->pm.local_addr_used++;
>  		ret = e->addr.id;

[ ... ]

> @@ -732,28 +734,13 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
>  /* Add the initial local address (ID0) to the local list: easier that way */
>  void mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk)
>  {

[ ... ]

> +	mptcp_local_address((struct sock_common *)ssk, &entry.addr);
> +	entry.addr.port = 0; /* msk port */
>  
> -out:
> -	spin_unlock_bh(&msk->pm.lock);
> +	/* Errors are fine: already added by the daemon, or no memory */
> +	mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);

[Severity: Low]
Can ID 0 end up linked to an address other than the initial one when the
error from mptcp_userspace_pm_append_new_local_addr() is ignored here?

The case would be a daemon that does not wait for the "created" event, and
sends contradictory requests:

  1. The daemon announces the initial address A, without a port, with ID 5.

  2. mptcp_pm_new_connection()
       mptcp_pm_userspace_add_id0()
         mptcp_userspace_pm_append_new_local_addr()
           addr_match && !id_match: returns -EINVAL, no ID0 entry is added

  3. The daemon sends MPTCP_PM_CMD_SUBFLOW_CREATE with ID 0 and another
     address B. Nothing matches, so {0, B} is added without being compared
     with the initial address.

Before this patch, mptcp_pm_userspace_add_id0() only looked for an existing
ID 0 entry, so {0, A} was still added in step 2, and step 3 was rejected
with -EINVAL.

The entry added in step 3 is then seen as the initial one, because only the
ID and the port are checked:

net/mptcp/pm_userspace.c:is_init_id0() {
	return entry->addr.id == 0 && entry->addr.port == 0;
}

So {0, B} is not counted in local_addr_used and not dumped. At this commit,
mptcp_userspace_pm_delete_local_addr() also keeps it if the subflow creation
fails.

The notes of this patch list this scenario as not handled, and the commit
message says that not adding the initial address a second time is intended.
No crash, memory corruption or leak was found, and the local_addr_used
accounting stays symmetric.

Later patches in the series also change the side effects:

  - "mptcp: pm: userspace: keep addr on subflow destroy" removes the ID0
    exception in mptcp_userspace_pm_delete_local_addr().

  - "mptcp: pm: userspace: allow announcing ID0 addr" documents that, without
    an ID0 entry, the choice of the address linked to ID 0 is left to the
    daemon.

  - "mptcp: pm: userspace: don't dump initial ID0" documents that ID0 entries
    without a port are not dumped.

  - At the end of the series, mptcp_pm_nl_subflow_create_doit() removes a
    newly added entry when the connect fails, including an ID0 one, and
    mptcp_pm_get_local_id() takes the ID from the list for the userspace PM,
    so A resolves to ID 5.

If this is left to the daemon on purpose, could the comment above the call
also mention that the initial address might already be listed with another
ID, and that ID 0 is then not reserved?

>  }
>  
>  static struct mptcp_pm_ops mptcp_pm_userspace = {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
