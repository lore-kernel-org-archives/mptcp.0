Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546794;
	b=ET5QnMyBhcay7ivMj4vJPr4JIxkQW/ZOMmWQhDR1GMYV7s4xfPxeodzqgYCv6XIbpLgk
	 bkKxg080BTf6N8s6BwBaSeGQa9UWpIoeq73cpdgSaxYq5S2grTiduhtSL8FAqwQzM3PYh
	 YyuZtUPXn+eQJULzvdkz6aq6fOCiYrPhNwgbm0kOrM6G+DrB8n0uMGcAzJWmZIgdjcH9R
	 tiX2+IWxQK+e+cjqTRZvZdZgL/YiOMlI2KJjmuBjY+M1SDomivSI91EDKBCo2g2Pp16xE
	 NaZu0bgZV15RsksHmHmtDtwkl7FXDZ0lTSlxUarvwlaDSN1qNie+kMDqfyQFMKHZRWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lOG2kdFsqg0Y88VPCMeOYHHmvpjnS5Vx8tRSufK0y3Y=;
	b=TNgMuZdCziBptiiFPk3Uo17ApREn3ggddweG81PZ8ooOA/nFzV/xXaVIacPqMThOd63s
	 1oeMUHLB5jHgO5IIyDOlNnHtCutGft3bp+s0FR9zSlImijkBgxhmio1OGzHE52ayswR2V
	 2q2hVf5QJNEMaiTgsfTOdrOpAndwJzJAaH8d6w31uyoJ6YjU4kVG16S81246hsSAAxQa0
	 bEopl/pOeLn29iiqizCplTlxqgE8Xc1yG+V0EVSLeAdvQWX13KWZkHMwZDJSi8tNNVwvC
	 x9aSazQClAYkwGexDyeYhN0oB6x3fGNI2yoLrC5QOM3tBL/Ex0ToPKf/hh/BLMaLfgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAi9nWDQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C93606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAi9nWDQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C4D01F000D9;
	Tue, 29 Dec 2026 12:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546794;
	bh=lOG2kdFsqg0Y88VPCMeOYHHmvpjnS5Vx8tRSufK0y3Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bAi9nWDQ7WHSNJvOfZFGIJZZZ9BA8Q0/GQUU54g9TjQETPuLJok6imBLJn0oyuWly
	 txhMupmZcbo+uiuTKCf/9cf9Bnn/ci8ynDiwZJMNczDVKRbR3/hPvioNzoPi7nVA/W
	 XYtDH2QkKGkdmia+duu1GdAv6g7iwvktsL6XQJC56g3prgNnbPzBcWWALa7eSFe+g1
	 0qyhwtplfOVQYzXX08zII/m5PDTlWEkQpe9EuLPS0yVgpz0FEMFEwS+vOCXfgpl/2j
	 XYK1TgqVW9ilYz+H5+xBpTMz8OFCVPY6MKyswtCLgbQ/Of5Z/RznmDhmopGZL9UeFp
	 kWH+Yl1ofv5eA==
Message-ID: <sashiko-outbox-291496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v10 01/19] mptcp: pm: userspace: lookup: match
 port in priority
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-1-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
 <20261229-mptcp-pm-userspace-id0-case-v10-1-446ff86ebfbd@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 12:19:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: TOCTOU race across pm.lock drop in
  mptcp_pm_userspace_get_local_id()
- [Medium] mptcp: unauthenticated MP_JOIN SYNs inject port-0 entries in
  userspace PM
--

commit 87ae89a433044ca6d8ed25e5eb4041f96dd61b2e
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: lookup: match port in priority

This commit updates mptcp_userspace_pm_lookup_addr() to prefer exact port
matches before falling back to wildcard (port 0) entries, and changes
mptcp_pm_userspace_get_local_id() to unconditionally clear skc->addr.port
before appending a new local address entry.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index f723a134356f3..bd19e3d641579 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -31,13 +31,19 @@ static struct mptcp_pm_addr_entry *
>  mptcp_userspace_pm_lookup_addr(struct mptcp_sock *msk,
>  			       const struct mptcp_addr_info *addr)
>  {
> -	struct mptcp_pm_addr_entry *entry;
> +	struct mptcp_pm_addr_entry *entry, *wildcard =3D NULL;
> =20
>  	mptcp_for_each_userspace_pm_addr(msk, entry) {
> -		if (mptcp_addresses_equal(&entry->addr, addr, false))
> -			return entry;
> +		if (mptcp_addresses_equal(&entry->addr, addr, false)) {
> +			if (addr->port =3D=3D entry->addr.port)
> +				return entry;
> +
> +			if (!wildcard && (!addr->port || !entry->addr.port))
> +				wildcard =3D entry;
> +		}
>  	}
> -	return NULL;
> +
> +	return wildcard;
>  }
> =20
>  static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *m=
sk,
> @@ -143,8 +149,6 @@ mptcp_userspace_pm_lookup_addr_by_id(struct mptcp_soc=
k *msk, unsigned int id)
>  static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
>  					   struct mptcp_pm_addr_entry *skc)
>  {
> -	__be16 msk_sport =3D  ((struct inet_sock *)
> -			     inet_sk((struct sock *)msk))->inet_sport;
>  	struct mptcp_pm_addr_entry *entry;
>  	int id;
> =20
> @@ -156,8 +160,8 @@ static int mptcp_pm_userspace_get_local_id(struct mpt=
cp_sock *msk,
>  	if (id !=3D -1)
>  		return id;
> =20
> -	if (skc->addr.port =3D=3D msk_sport)
> -		skc->addr.port =3D 0;
> +	/* Same ID for all the subflows using this address */
> +	skc->addr.port =3D 0;
> =20
>  	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
>  }

[Severity: Medium]
Can clearing skc->addr.port after releasing msk->pm.lock race with a
concurrent netlink command adding a port-specific entry?

subflow_token_join_request() calls mptcp_pm_get_local_id() in softirq
without lock_sock(msk), so it is serialized against
mptcp_pm_nl_announce_doit() and mptcp_pm_nl_subflow_create_doit() only by
msk->pm.lock:

CPU0 (softirq)                      CPU1 (netlink)
subflow_token_join_request()
  mptcp_pm_userspace_get_local_id()
    spin_lock_bh(&msk->pm.lock)
    lookup(IP A, port P) -> NULL
    spin_unlock_bh(&msk->pm.lock)
                                    mptcp_pm_nl_announce_doit()
                                      spin_lock_bh(&msk->pm.lock)
                                      append(IP A, port P, id K)
                                      spin_unlock_bh(&msk->pm.lock)
    skc->addr.port =3D 0
    append_new_local_addr(IP A, 0)
      spin_lock_bh(&msk->pm.lock)
      match(port 0 =3D=3D port P) -> no
      insert(IP A, port 0, id M)    <-- wrong ID M allocated
      spin_unlock_bh(&msk->pm.lock)
  mptcp_pm_is_backup(IP A, port P)  <-- reads flags from id K

Because mptcp_userspace_pm_append_new_local_addr() re-checks the list with
use_port =3D true against port 0, it misses the concurrently added
(IP A, port P, id K) entry.

The joining subflow then gets the newly allocated ID M while
mptcp_pm_is_backup() reads the backup flag from ID K.  The spurious
(IP A, port 0, id M) entry also remains in userspace_pm_local_addr_list,
blocking later daemon registration of (IP A, port 0) with another ID.

Holding msk->pm.lock continuously across the lookup and append (since
sock_kmemdup() uses GFP_ATOMIC) would close this race.

[Severity: Medium]
Can an unauthenticated MP_JOIN SYN on an unannounced port now inject a
permanent port-0 entry for an IP that already has a port-specific entry?

subflow_check_req() calls subflow_token_join_request() ->
mptcp_pm_get_local_id() before mptcp_pm_announced_has_ssk() rejects
unannounced ports and before HMAC validation.

When the daemon only has (IP A, port P1, id K) registered, an MP_JOIN SYN
to (IP A, port P2) now misses in mptcp_userspace_pm_lookup_addr().
mptcp_pm_userspace_get_local_id() then clears skc->addr.port and appends
(IP A, port 0, id M), which is not removed when the SYN is rejected.

A remote peer knowing the cleartext token can thus consume sk_omem_alloc
and an address ID, and cause later daemon registrations of (IP A, port 0)
with a different ID to fail with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-mptcp-pm-u=
serspace-id0-case-v10-0-446ff86ebfbd@kernel.org?part=3D1
