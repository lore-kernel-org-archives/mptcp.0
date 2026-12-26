Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249022;
	b=vvDbAj44vT/kUrgucE3LqCqEWLukWsHqlJp6xGe2fN+ubISTvl0U15QS6dbwcf73jkot
	 4e+tLWmFKBPvmy+jsCIKEDXRGBM9wT7Gh+hT79JpAw5tA5MUqnhw2aUSOo6iKm/6ao5pw
	 Dno7uav60uGvl1cxeW1770TttiTnwiIAh0Xquhjl09tKU98f2L9syNwfyVgyrmjkpL8+0
	 VnrA8pHkAJhTC/9WnYOg4LByt/tcAFdvnw5iubVffOnFrwo2jd9h+O4qQMiS4yCzxsMOW
	 WHzyyvZl7GHWwqSVsdCJCgcDewspCdATB1VhociBiN65AqyRgOITLA5RNjdt7ddYYmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249022;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u5nYtLe9pHbnW7wtO5J52X95VJFpImXAz3jP3+qeYfc=;
	b=ssvR+5YRH3j91k7IF+3jal9fMXd351phpmH3GqzdpvcDjDCNncUbySFDe94qY66HxbCe
	 v+3DbmzR10oFzRFciTxrx27169hcTwhPiU9xgHN9Px7jGGtoU+lEJlxHmWspPSmnqeixS
	 Hw725ACi0XwxaV0KCwWOTWIBEAg0kOmNEEPws9jR372nujV7GLEJEhdWJD2XFpDytZhX7
	 uFF/qDvAcK61mrjs6R7zEiyyjG59cxINUfQxU39ow9XkJhfZhtDa3CfHeCqgvq5jvC8As
	 IJyzwFQ46LV8+w9moWfp44ZzFokDUutrvDyijOqB+HSndw1ICQkkHDVmO5MvUwaBFew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyVfcA0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8B6606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyVfcA0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6240C1F000D9;
	Sat, 26 Dec 2026 01:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249021;
	bh=u5nYtLe9pHbnW7wtO5J52X95VJFpImXAz3jP3+qeYfc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nyVfcA0MOycMHXH5yhUn3hFoQi7L1vy0+W1xeAPrOcYBKxWjcBHm+fMOpaVQ3Qw6p
	 jIRcW/2eK8cVPwqNpjb0G9zs5Qfw8R7dC/OowQJsymRHKZoKTzR0fkrAgTPKFN7coi
	 h5GXnminHyfv/mKLi3EVcBaPPB0+xYiAG4kyKDLY/ljZ9lPqSKPfxSKkWIvwlzjqab
	 IplJz81K13D25tEv1ERQxiB4pNdUmaduoL01mTRXMVjnCBrRdwibr2DZX8tiLNLiTI
	 saGvkaZpDI2bAW+d129jRGqcyqDa4GhrvEgp1kRYHeQmVwSdBhRaj04U8N3kHXP28G
	 vBK/uM5Bz6f8A==
Subject: Re: [PATCH mptcp-net v9 01/19] mptcp: pm: userspace: lookup: match
 port in priority
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:00 +0000
Message-ID: <179824902091.3131.15382977498082780721@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-1-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-1-b2d3d2611e5b@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, mptcp_pm_userspace_get_local_id() can return
  -EINVAL for an address that is only known with another specific port…
- [Medium] In mptcp_userspace_pm_set_flags(), an MPTCP_PM_CMD_SET_FLAGS
  request without a local port can update the BACKUP flag of one address…
- [Medium] At this commit, mptcp_pm_nl_subflow_destroy_doit() selects the
  address entry to delete by address and port instead of by the local_id…
- [Low] mptcp_pm_userspace_get_local_id() does the lookup and the
  insertion in two separate pm.lock critical sections, and now clears…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but at this
  commit an MP_JOIN to a separately announced port on the initial local…
- [Medium] This problem wasn't introduced by this patch, but at this
  commit MPTCP_PM_CMD_SUBFLOW_DESTROY on one subflow removes the address…

--

mptcp: pm: userspace: lookup: match port in priority

This commit makes the userspace PM address lookup prefer an entry with the
same port, and fall back to a match where one side has no port. Entries added
by the kernel for an address not known yet are no longer linked to a specific
port, so all the subflows using this address share the same ID.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index f723a134356f3..bd19e3d641579 100644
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
Can MPTCP_PM_CMD_SET_FLAGS without a local port now update the backup flag of
one entry, but send the MP_PRIO on a subflow using another ID?

mptcp_pm_parse_entry() leaves the port at 0 when the attribute is not given,
so mptcp_userspace_pm_set_flags() cannot tell "no port given" apart from
"entry without a port". The new check then treats it as an exact match for
the port 0 entry.

For example, with the same address B used both with and without a port:

  - announce B:P with ID 1, then B without a port with ID 2
  - the peer joins B:P, and this subflow gets ID 1
  - SET_FLAGS is sent with address B, the backup flag and the remote
    endpoint, but no local port

The two selections in mptcp_userspace_pm_set_flags() are independent:

	entry = mptcp_userspace_pm_lookup_addr(msk, &local->addr);
	...
	ret = mptcp_pm_mp_prio_send_ack(msk, &local->addr, &rem, bkup);

The first one returns the entry with ID 2. In mptcp_pm_mp_prio_send_ack(), the
local port is ignored when it is 0:

	if (!mptcp_addresses_equal(&local, addr, addr->port))
		continue;

so the subflow with ID 1 can be picked, and the command returns success.
Later subflows accepted on B:P would then not be requested as backup, while
the ones using B with other ports would be.

With this insertion order, the previous lookup returned B:P (ID 1), which was
consistent with the modified subflow. The opposite order could already
diverge before this patch.

The notes below the "---" line say that SET_FLAGS without a local port is
ambiguous and not handled, and this is still the case at the end of the
series. Could the entry be selected from the ID of the matched subflow, or
could this limitation be mentioned in the commit message?

[Severity: Medium]
At this commit, can this exact-port preference cause
mptcp_pm_nl_subflow_destroy_doit() to delete the wrong entry?

The entry to delete is selected with the address and port from the request,
not with the local_id of the subflow being destroyed:

	mptcp_userspace_pm_delete_local_addr(msk, &addr_l);

For example:

  - announce A without a port with ID 10
  - the peer joins A:P, and this subflow gets ID 10
  - announce A:P with ID 11
  - SUBFLOW_DESTROY is sent for the subflow on A:P

The lookup now returns the A:P entry, so ID 11 is removed from the list and
ID 10 is kept. A later MPTCP_PM_CMD_REMOVE for ID 11 then fails.

This looks to be fixed later in the series by "mptcp: pm: userspace: keep
addr on subflow destroy", which removes this deletion.

[Severity: Medium]
This isn't a bug introduced by this patch, but is this exact-port match
bypassed for the ID lookup when the address is the initial one?

mptcp_pm_get_local_id() in net/mptcp/pm.c compares the address with the msk
one without the port, and returns before calling the userspace PM:

	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false))
		return 0;

If A is the initial local address, and A:Q has been announced with a non-zero
ID, an MP_JOIN to A:Q still gets ID 0. A later RM_ADDR for the announced ID
would then not match this subflow.

mptcp_pm_is_backup() has no such shortcut, so in subflow_token_join_request()
the ID and the backup flag can come from two different entries.

Later patches in the series resolve this: the early return no longer applies
to the userspace PM, and "mptcp: pm: kernel: use announced ID for initial
addr:port" covers the in-kernel PM.

> +
> +			if (!wildcard && (!addr->port || !entry->addr.port))
> +				wildcard = entry;
> +		}
>  	}
> -	return NULL;
> +
> +	return wildcard;
>  }

[ ... ]

> @@ -156,8 +160,8 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
>  	if (id != -1)
>  		return id;
>  
> -	if (skc->addr.port == msk_sport)
> -		skc->addr.port = 0;
> +	/* Same ID for all the subflows using this address */
> +	skc->addr.port = 0;

[Severity: Medium]
This is a pre-existing issue, but what happens to this shared entry when only
one of the subflows using it is destroyed?

mptcp_pm_nl_subflow_destroy_doit() calls
mptcp_userspace_pm_delete_local_addr(), which unlinks and frees the entry
without checking whether other subflows still use its ID:

	/* TODO: a refcount is needed because the entry can
	 * be used multiple times (e.g. fullmesh mode).
	 */
	list_del_rcu(&entry->list);
	sock_kfree_s(sk, entry, sizeof(*entry));

If two MP_JOINs to A share the entry with ID N, SUBFLOW_DESTROY on one of them
removes it while the other subflow still uses ID N.

mptcp_userspace_pm_append_new_local_addr() only looks at the entries still in
the list to pick a new ID, so ID N can then be given to another address.
MPTCP_PM_CMD_REMOVE for ID N also fails.

This is fixed later in the series by "mptcp: pm: userspace: keep addr on
subflow destroy".

[Severity: Low]
Is it intended that the port is cleared between the two pm.lock sections in
mptcp_pm_userspace_get_local_id()?

The lookup is done with the original port, then the lock is released, and
mptcp_userspace_pm_append_new_local_addr() takes it again to check the list
with port 0:

CPU1 (MP_JOIN to A:P)                  CPU2 (MPTCP_PM_CMD_ANNOUNCE)
mptcp_pm_userspace_get_local_id()
  lookup of A:P: no entry
  spin_unlock_bh(&msk->pm.lock)
                                       adds A:P with ID 5
  skc->addr.port = 0
  append_new_local_addr()
    A:0 does not match A:P
    adds A:0 with ID N

The subflow then uses ID N instead of 5.

The result is the same as when the MP_JOIN is handled just before the
announce, which the commit message allows, so there is no inconsistent state
here. If this is expected, would a short comment be useful?

>  
>  	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);

[Severity: Medium]
At this commit, can this return -EINVAL for an address only known with another
specific port, when the list contains an ID 0 entry?

For example:

  - SUBFLOW_CREATE with ID 0 stores an ID 0 entry
  - announce A:P with ID 10
  - the peer sends an MP_JOIN to A:Q

The new mptcp_userspace_pm_lookup_addr() returns NULL for A:Q, so
mptcp_userspace_pm_append_new_local_addr() is called with needs_id set and
entry->addr.id still at 0. In its loop:

	id_match = (e->addr.id == entry->addr.id);
	if (addr_match || id_match)
		break;

the "no ID yet" value matches the real ID 0 entry. Only id_match is set, so
ret stays at -EINVAL, and subflow_token_join_request() refuses the MP_JOIN.
A subflow created from any address can fail in the same way.

Before this patch, the lookup ignored the port and returned the existing ID.

The notes below the "---" line describe a form of this, and the next patch in
the series, "mptcp: pm: userspace: properly handle the ID0 case", fixes it.
Could that fix be placed before this patch, to avoid the issue during a
bisection?

>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
