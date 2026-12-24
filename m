Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104670;
	b=pHaVFEpBFPTumuUvVmG+stogUxTtyy5MB2GjJFR2HP/FxVhFbhO3BQ6EbQ7sBSPza8FX
	 7BW/2CRDcntzSoAUt5evBRAuSu+EXU2JPOq5xtVgKyQHlmnDoERDVxj4sXzJ0k4ciZrOx
	 20dYepoaHnobE/XQfRS8u/mxkZaBbpc6pYuPjYnO4TVip8WVREEsVXsML5U6qXgJ+UyE1
	 1RNxcGbO8fxXXhQJ4Iq/8PYpZNtEBG510cAcNSvvOnWslao3ueklsTxtQ/eoYtqcYea1d
	 fh4KVgMqSAtaeBralzsv414q9H0bvjoFnYObVaRn99tAAFFK5bWBF7adj1VkHT06Cig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104670;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=f9R1ADbcNHgO7QeGSHQhgA5jN+s82BytnUnGVRTb2Hg=;
	b=LcTqtXJDL5x6m6n9U0Sv6AfViIVCPPe4d0LDyHos8S++54TkK0gJDYAMCJkcdPE8o0SX
	 evPKbCFYNwP1D+EXjRc3aGeHB0LLkoC3u1URQKlP3XyzQhsFU7wR+EzAW/rCC6IEAkabY
	 WuT37lEqNz8+A9o7ElSaoffjL7l4JcYM/lQYy1ZBskF3jYkPOIuM2WRby/war4PXkfj0f
	 KU9l6vb7iMrOiGodaEwSYQ1rnCr55btFXAy2cb6nryvaqKyPd3KwAuIjy0tjcPlOLQa3O
	 ngcZ/+aKzyfSgMvl65eAkg8SYD2uoEQ+/VbsJ5eyG0k+3cPQbklpcIQJInQO5ztYq5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QziejR/g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F10A606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 09:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QziejR/g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 835C31F000D9;
	Thu, 24 Dec 2026 09:31:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104669;
	bh=f9R1ADbcNHgO7QeGSHQhgA5jN+s82BytnUnGVRTb2Hg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QziejR/guP6Yc6l/nTW822f34nGUWZzquysUTmbCSkEEwLRpShDRbzLbFowO8Nieg
	 Cbjn6oPu2i8ZyfsYXSiFB19lCl7RSf+5VdtHtcWxVCsqc7WQxtXW/kbC77mRh3kvn8
	 j00Rj+K5xWU3CZx9pzOpGC43TQsEV1aTaK3zAsHFo81WMjminhxuN1i5hrj4ZrJZa5
	 D/5v7SK+p2323/u7Ym6fRcG0w1UgnGzAb3uHrt0CqCzYaV8S0EOh8Vl/kJx4T8c5Te
	 Tk3xOp09THVasFRHWYQeNufm4p79bYZKj8Wmm4fq/+wrSnG3f/Brn5AWwRbScEjVpe
	 28ZnhYG7DT4fA==
Subject: Re: [PATCH mptcp-net v8 01/16] mptcp: pm: userspace: lookup: match
 port in priority
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 09:31:09 +0000
Message-ID: <179810466907.3131.9537597155577876450@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-1-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-1-4fe2ae8655ec@kernel.org>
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

Critical: 0 · High: 0 · Medium: 4 (1) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp_userspace_pm_lookup_addr() in net/mptcp/pm_userspace.c
  now returns NULL when an entry has the same address but both ports are…
- [Medium] At this commit, mptcp_userspace_pm_lookup_addr() returns NULL
  for an address known only with another non-zero port.
- [Medium] At this commit, mptcp_pm_nl_subflow_destroy_doit() calls
  mptcp_userspace_pm_delete_local_addr() with only the address and port…
- [Medium] With the stricter port matching in
  mptcp_userspace_pm_lookup_addr(), an incoming MP_JOIN SYN to an…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_get_local_id() in net/mptcp/pm.c compares the local address…
- [Low] This problem wasn't introduced by this patch, but
  mptcp_userspace_pm_set_flags() selects the address entry to update and…

--

mptcp: pm: userspace: lookup: match port in priority

This commit changes the userspace PM local address lookup to prefer an entry
with the same address and port. If there is no exact match, it falls back to
the first entry with the same address where either the entry's port or the
requested port is 0.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index f723a134356f3..f335eef1d2c98 100644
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
Can destroying one subflow now delete an entry that belongs to another
address ID?

In net/mptcp/pm_userspace.c, mptcp_pm_nl_subflow_destroy_doit() passes only
the address and port of the subflow, and the result of the lookup is not
checked against the subflow's local ID:

mptcp_pm_nl_subflow_destroy_doit()
  mptcp_userspace_pm_delete_local_addr(msk, &addr_l)
    entry = mptcp_userspace_pm_lookup_addr(msk, &addr->addr);
    list_del_rcu(&entry->list);

For example, take {A:0, id 1} backing a subflow that uses ephemeral port P,
and {A:P, id 2} being announced. A SUBFLOW_DESTROY for A:P matches
{A:P, id 2} exactly and removes it, although the subflow uses ID 1.

A later REMOVE for ID 2 would then fail without sending an RM_ADDR, and the
ID could be reassigned while still in use.

This is fixed later in the series by "mptcp: pm: userspace: keep addr on
subflow destroy", which removes the deletion from the destroy path. Should
that commit come before this one?

[Severity: Medium]
This is a pre-existing issue, but can this exact port match be bypassed when
the address is the same as the initial one?

mptcp_pm_get_local_id() in net/mptcp/pm.c ignores the port and returns ID 0
before calling the userspace PM:

	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false))
		return 0;

If the msk is on A:80 and the daemon announces {A:5000, id 4}, an MP_JOIN to
A:5000 passes the announced port check, but is answered with ID 0 in the
SYN/ACK. A later RM_ADDR for ID 4 would then not match that subflow on the
peer side.

mptcp_pm_is_backup() has no such shortcut, so the backup flag is still taken
from the {A:5000} entry.

This code is unchanged at the end of the series.

[Severity: Low]
This isn't a bug introduced by this patch, but can
mptcp_userspace_pm_set_flags() in net/mptcp/pm_userspace.c update one entry
while MP_PRIO is sent on a subflow using another one?

The entry and the subflow are selected independently:

mptcp_userspace_pm_set_flags()
  entry = mptcp_userspace_pm_lookup_addr(msk, &local->addr);
  mptcp_pm_mp_prio_send_ack(msk, &local->addr, &rem, bkup)
    if (!mptcp_addresses_equal(&local, addr, addr->port))
        continue;

Suppose the list holds {A:P, id 2} and {A:0, id 1}, and SET_FLAGS is sent for
A without a local port. With this patch, the lookup always selects {A:0}.

mptcp_pm_mp_prio_send_ack() treats port 0 as a wildcard instead, and picks the
first active subflow matching the address and the remote endpoint. That
subflow may be the one using {A:P}.

Before this patch, the first entry in list order was updated, so the mismatch
was already possible with {A:0} listed first. With {A:P} listed first and a
target subflow on {A:P}, the mismatch is new.

> +
> +			if (!wildcard && (!addr->port || !entry->addr.port))
> +				wildcard = entry;

[Severity: Medium]
Does this break local ID reuse for subflows created with an unspecified local
address (0.0.0.0 or ::)?

The lookup in mptcp_userspace_pm_lookup_addr() now returns NULL when the
address is the same, but both ports are non-zero and differ.

For an unspecified local address, __mptcp_subflow_connect() in
net/mptcp/subflow.c leaves local_id at -1. The ID is resolved after routing,
using the real source address and the ephemeral port:

subflow_rebuild_header()
  subflow_chk_local_id()
    mptcp_pm_get_local_id()
      mptcp_pm_userspace_get_local_id()

On a miss, only the msk source port is normalized to 0:

	if (skc->addr.port == msk_sport)
		skc->addr.port = 0;

	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);

If the source address A is not the initial one and is not in the list yet, the
first subflow stores {A:E1, id N}. The next one uses A:E2, no longer matches
{A:E1}, and gets another entry with another ID. Before this patch, the address
only match returned N for all of them.

The same address is then used with a different ID for each subflow, so an
RM_ADDR for one ID no longer covers the others. Once all the IDs are used, the
append returns -ENOSPC and the connect fails.

The commit message says that subflows created without forcing the source port
still need to match. Should this case be covered too? It looks like the
problem is still present at the end of the series.

[Severity: Medium]
At this point in the series, can an MP_JOIN that used to be accepted be
refused when the address is only known with another non-zero port?

After the NULL return, mptcp_pm_userspace_get_local_id() calls
mptcp_userspace_pm_append_new_local_addr() with needs_id set and a placeholder
ID of 0. That placeholder is compared with the real entries:

	id_match = (e->addr.id == entry->addr.id);
	if (addr_match || id_match)
		break;

Suppose the list holds an ID 0 entry for address C, followed by
{B:8080, id 5}. An MP_JOIN on B with another port then hits id_match without
addr_match, and -EINVAL is returned.

subflow_token_join_request() in net/mptcp/subflow.c then refuses the join and
increments MPJOINNOIDFOUND. Before this patch, ID 5 was returned.

This is fixed later in the series by "mptcp: pm: userspace: properly handle
the ID0 case", but the dependency is only mentioned below the --- line. Could
it be recorded in the commit message, or the order changed, to help with
bisection and stable backports?

[Severity: Medium]
Can a rejected MP_JOIN SYN now leave an entry and a used address ID behind,
for an address that was already known?

In net/mptcp/subflow.c, the ID is resolved before the port is checked, and
before any HMAC validation:

subflow_check_req()
  subflow_token_join_request()
    mptcp_pm_get_local_id()
      mptcp_pm_userspace_get_local_id()
        mptcp_userspace_pm_append_new_local_addr()
  ...
  if (!mptcp_pm_announced_has_ssk(subflow_req->msk, sk_listener)) {
      SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MISMATCHPORTSYNRX);
      ...
      return -EPERM;

For example, the daemon announced {A2:8080, id 5}, the msk source port is 443,
and another MPTCP listener exists on A2:9090. A SYN with a valid token sent to
A2:9090 no longer matches the existing entry, so {A2:9090} is appended with
the lowest free ID.

The SYN is then rejected by the announced port check, but nothing removes the
new entry. A later ANNOUNCE or SUBFLOW_CREATE using that ID for another
address would fail with -EINVAL.

Before this patch, the address only match returned ID 5 and created no state.
Fully unknown addresses were already affected, and this patch extends that to
known ones. The problem looks to be still present at the end of the series.

> +		}
>  	}
> -	return NULL;
> +
> +	return wildcard;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec%40kernel.org
