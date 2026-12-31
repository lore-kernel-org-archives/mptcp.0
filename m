Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696986;
	b=kiUW+FHBDPmqikSQncVM8p+RG24UlU+mjhBvzWsusZBh/POxYgNrZexLTeJy8F63aN/X
	 aZKm8KFH7u+8HZYvGb1p7AVPgJjuDytfuVniatND6JoEHwOHW7iNxeftb9hd76o+Wl4CZ
	 R9a3V1/6RTT1OBqpiS5aWcMY0j4akZ0FlHETpaMimhMUHIIH96wEXPL9Mq/iUcmprtCC1
	 8moS8ly3kBwN/N0d1o4WA6Rq1m4i9ohDIij0faWpIFWSU13JaU6CV+zgxdlS6xr6MEeV+
	 Ofteyhtf1pePE1862HmVTpQhhSE2IIHG7fDuj6IKSKpaI9jUlAeWMF2qw7Crxt69P5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696986;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7uyMPl+kaoh2kcCUorxJc3MRJwI1J8xVzGJ+7YXwOaI=;
	b=yB4NnI3qn39EP1xQpSOMrQHhEHxk8G2OXVzqkVhyozq5ypZAoe4U5BsL9StblC/Rikew
	 gsPYflWtQRxFNeVJl9nozbMsRWVcuh30QbId4QJtFNoACkBzfvWluLwKE3wXv7iIVowZt
	 Oir/Mq7VQ4mhtE37P280NNsJ02VZaQpny5P3pc+OFEWLV5mH1nWCfejT/c9TW+gIQJmgv
	 5DzaQhhYS8/Cra7gGgln1P0JRi283hlyBh/q2eGi3MA8KJLw1Pe71vgi43wN/2GuJNIdF
	 s6xshCps5uK2Zw7LIxJIyQYfdBY4y5PyG68S0D32r3w9SeqFQPY+dTdSYAo/FgZOmFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahHUjEww;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D325C606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 06:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahHUjEww
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EA6C1F000DB;
	Thu, 31 Dec 2026 06:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696986;
	bh=7uyMPl+kaoh2kcCUorxJc3MRJwI1J8xVzGJ+7YXwOaI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ahHUjEwwMUkXcpMMcVp2EPyn+tWs/oXNcnLJLzKLd1zGi2QqCi9Ldsoia3WjhVSPU
	 f/t7MF55oS9fqiuIt/0/jHThOyhDsjOsHI5DqhoPvrIPv0aHfiUuwM1geIqxgt+8b5
	 9CVD3yDVNgWz6Eozmp2RoDd0MJARMTyDo2yDFIG7OwfoulAukoPlBXxxZ4Me2FaLF6
	 QqyFoQZ6cSr2PHbGPL61GYAbxOZ0Ttqo+b7A510ja9ZcDHOvBNC9Mura8Yj05/H/Gm
	 c+DRLtK3noJNyYTPGcELRhARTLYc7POZIkX0CybwIVkC+Q2S42DlK8vHjwJPXHBM/o
	 FCv/0EyoirhCw==
Subject: Re: [PATCH mptcp-net v10 01/19] mptcp: pm: userspace: lookup: match
 port in priority
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 31 Dec 2026 06:03:05 +0000
Message-ID: <179869698569.3131.11104577846596171262@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-1-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-1-446ff86ebfbd@kernel.org>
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

Critical: 0 · High: 0 · Medium: 4 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] With this patch alone, mptcp_pm_userspace_get_local_id() can
  fail for an address that is only known with another specific port, if…
- [Medium] At this commit, MPTCP_PM_CMD_SUBFLOW_DESTROY can free the
  wrong address entry.
- [Medium] An MP_JOIN SYN that is rejected because its port has not been
  announced now leaves an entry covering the whole address in the…
- [Medium] mptcp: TOCTOU race across pm.lock drop in
  mptcp_pm_userspace_get_local_id()

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but at this
  commit mptcp_pm_get_local_id() returns ID 0 for any port on the…
- [Medium] This problem wasn't introduced by this patch, but
  MPTCP_PM_CMD_SET_FLAGS without a local port can update the backup flag…
- [Medium] This problem wasn't introduced by this patch, but at this
  commit a port-0 entry is shared by all the subflows using the same…

--

mptcp: pm: userspace: lookup: match port in priority

This commit makes the userspace PM address lookup prefer an entry with the
same port, and fall back to a match where one of the two ports is 0. It also
always clears the port when the kernel adds an entry by itself, so that all
the subflows using the same address get the same ID.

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
With this exact-port priority, can MPTCP_PM_CMD_SUBFLOW_DESTROY free the
wrong address entry?

mptcp_pm_nl_subflow_destroy_doit() only passes the address and the port to
mptcp_userspace_pm_delete_local_addr(), which frees whatever this lookup
returns, without checking the local_id of the subflow:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_delete_local_addr() {
	entry = mptcp_userspace_pm_lookup_addr(msk, &addr->addr);
	...
	list_del_rcu(&entry->list);
	sock_kfree_s(sk, entry, sizeof(*entry));
	...
}

For example:

- an MP_JOIN on A:8080 creates {A, port 0, ID 1}
- the daemon announces A:8080 with ID 6
- the daemon destroys the subflow using ID 1, with A:8080 as local address

The lookup then returns the entry with ID 6, and this one is freed. A later
MPTCP_PM_CMD_REMOVE for ID 6 would fail, and no RM_ADDR could be sent.

This looks resolved later in the series by "mptcp: pm: userspace: keep addr
on subflow destroy", which removes this deletion. Is it OK to have this
regression between the two commits?

[Severity: Medium]
This isn't a bug introduced by this patch, but can this exact-port match be
bypassed when the initial address is used with another port?

mptcp_pm_get_local_id() has an address-only shortcut which runs before the
userspace lookup:

net/mptcp/pm.c:mptcp_pm_get_local_id() {
	...
	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false))
		return 0;
	...
}

If the daemon announced the initial address with port 5000 and ID 10, an
MP_JOIN to this port gets local ID 0. Removing ID 10 would then not close
this subflow.

Just after that, subflow_token_join_request() calls mptcp_pm_is_backup(),
which has no such shortcut. The backup flag is then read from the entry with
ID 10, while the subflow uses ID 0.

This appears to be resolved later in the series by "mptcp: pm: userspace: no
ID0 exception for RM_ADDR", which disables the shortcut for the userspace PM.

[Severity: Medium]
This is a pre-existing issue, but could MPTCP_PM_CMD_SET_FLAGS without a
local port update the backup flag of one entry, and send the MP_PRIO on a
subflow using another ID?

mptcp_userspace_pm_set_flags() picks the entry from the local address only.
With a port set to 0 in the request, the port-0 entry now always wins here.

mptcp_pm_mp_prio_send_ack() takes port 0 as any port, and also filters on the
remote address:

net/mptcp/pm.c:mptcp_pm_mp_prio_send_ack() {
	...
	if (!mptcp_addresses_equal(&local, addr, addr->port))
		continue;
	...
}

With these two entries:

  {B, port P, ID 1}, used by a subflow to R1
  {B, port 0, ID 2}, used by a subflow to R2

a request for B without a port and with R1 as remote changes the flags stored
for ID 2, while the MP_PRIO is sent on the subflow using ID 1.

The notes sent with the patch list this ambiguous case as not handled, and
the two independent selections are still there at the end of the series.
Should the entry be selected from the matched subflow instead?

> +
> +			if (!wildcard && (!addr->port || !entry->addr.port))
> +				wildcard = entry;

[Severity: Medium]
At this commit, can an MP_JOIN be refused when its address is only known with
another specific port, and the list also has an ID 0 entry?

An entry with a different non-zero port is no longer returned here. So with
{B, port P, ID 5} and any ID 0 entry in the list, an MP_JOIN to B:Q misses,
and mptcp_pm_userspace_get_local_id() tries to append a new entry with
addr.id set to 0 and needs_id set to true.

The unrelated ID 0 entry then matches the unset ID:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_append_new_local_addr() {
	...
	id_match = (e->addr.id == entry->addr.id);
	if (addr_match || id_match)
		break;
	...
}

Here id_match is true and addr_match is false, so -EINVAL is returned, and
subflow_token_join_request() refuses the MP_JOIN. The previous address-only
lookup returned an ID in this case.

This is resolved by the next patch in the series, "mptcp: pm: userspace:
properly handle the ID0 case". Could the commit message mention this
temporary regression?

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
Can this race with the daemon adding an entry for the same address and
port, now that the port is always cleared between the two pm.lock
sections?

The notes sent with the patch say:

    The port can be cleared without the lock: the list is checked again
    when adding the new entry.

But this second check is done with the port already set to 0, and with
use_port set to true:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_append_new_local_addr() {
	...
	addr_match = mptcp_addresses_equal(&e->addr, &entry->addr, true);
	if (addr_match && entry->addr.id == 0 && needs_id)
		entry->addr.id = e->addr.id;
	...
}

So it only catches a port-0 entry added in the meantime, not one with a
specific port. subflow_token_join_request() doesn't hold the msk socket
lock, so only pm.lock serialises it with the Netlink commands:

- an MP_JOIN to A:P looks up the list, finds nothing, and releases
  pm.lock
- MPTCP_PM_CMD_ANNOUNCE or MPTCP_PM_CMD_SUBFLOW_CREATE adds
  {A, port P, ID K}
- the MP_JOIN path clears the port, doesn't match this new entry, and
  appends {A, port 0, ID M}

subflow_req->local_id is then set to M, while mptcp_pm_is_backup(),
called just after, does a new lookup with A:P and reads the backup flag
from the entry with ID K. The extra port-0 entry also stays in the list
until ID M is removed or the socket is closed, and the daemon cannot use
A without a port with another ID in the meantime.

Before this patch, the port was only cleared when it was the msk one.
For any other port, the second check matched the new entry, and ID K was
returned.

The window is small, but this still seems to be the case at the end of
the series, where subflow_check_req() also keeps this local ID with the
userspace PM: the SYN-ACK would then carry ID M instead of K.

Could the lookup and the append be done in the same pm.lock section,
e.g. with a helper expecting the lock to be held? The allocation there
is already done with GFP_ATOMIC. Or would it be better to look for the
original port again before adding the port-0 entry?

[Severity: Medium]
Can a refused MP_JOIN now leave an entry covering the whole address in the
userspace PM list?

subflow_check_req() gets the local ID, which can append an entry, before
checking that the port has been announced:

net/mptcp/subflow.c:subflow_check_req() {
	...
	subflow_req->msk = subflow_token_join_request(req);
	...
	if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
		...
		if (!mptcp_pm_announced_has_ssk(subflow_req->msk, sk_listener)) {
			...
			return -EPERM;
		}
	...
}

Take a SYN to A:P2, where A is not the initial address and has no entry in
the list, and where an MPTCP listener exists on P2, a port that differs from
the msk one and is not, or no longer, announced. {A, port 0, ID 1} is
appended, then the SYN is rejected with -EPERM, and nothing removes the entry.

If the daemon later sends MPTCP_PM_CMD_ANNOUNCE or
MPTCP_PM_CMD_SUBFLOW_CREATE for A without a port and with ID 5, then
addr_match is true and id_match is false in
mptcp_userspace_pm_append_new_local_addr(), and -EINVAL is returned. This
lasts until the daemon removes an ID it never assigned.

Before this patch, the leftover entry was {A, port P2, ID 1}, and the same
request was accepted unless it used the ID picked by the kernel.

The commit message says:

    After that, the userspace daemon cannot use this address with another ID,
    except with a specific port, as it was already the case after an MP_JOIN
    to the initial port.

but it doesn't say that a refused MP_JOIN has the same effect. This still
seems to be the case at the end of the series.

Could the port be validated before getting the local ID, or the new entry be
removed when the SYN is rejected?

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens to this shared
port-0 entry when only one of the subflows using it is destroyed?

MPTCP_PM_CMD_SUBFLOW_DESTROY has this call chain:

mptcp_pm_nl_subflow_destroy_doit()
  -> mptcp_userspace_pm_delete_local_addr()
    -> mptcp_userspace_pm_lookup_addr()

If two subflows use {A, port 0, ID N}, destroying one of them with its real
source port falls back to the port-0 entry, which is then freed. There is no
reference count, as noted by the existing TODO in
mptcp_userspace_pm_delete_local_addr().

The other subflow still uses ID N, but this ID is no longer in the list: it
can be given to another address, and MPTCP_PM_CMD_REMOVE for this ID fails.

This looks resolved later in the series by "mptcp: pm: userspace: keep addr
on subflow destroy", which keeps the entries until MPTCP_PM_CMD_REMOVE.

>  
>  	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd%40kernel.org
