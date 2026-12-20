Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797766740;
	b=PuYTioIkQhv3K2F7+M6n41ecs1QJtEK9j8CUKSgU78qtR/5q5I35QeFCQUmjmVxuE9dP
	 kZPrRgvN8FidnxYK0NPFlmd8I4aBiqBhJqZ4GyBRosPmCDWVlzQrRQdjTCKfQJfzi7K1T
	 u0PpQvxn9zIc1RGE7Ek2feM50msNSu/xECe37+Ck7PgniiASkLkw/vrZmuxvE8l061nHX
	 JwQXqR61FJiMjtw6s5/fuqZ4a/8MxpJBFu1TwODQUzQyFqJXQby+hvjohX+cNxRFJfvhS
	 kTHfTOhlQMRnrk/Gn2dw/Vh2r+AXFYdV0MRSdh9lTiZ7l0mHhiiZDmwz1rYwYGXuMjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766740;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZeE2r2CnalAdzqQu/iuGRJTtr+B8RPUx0D6ZH4mRyJE=;
	b=Fe7iCCX250iaL3IE/6M4oNJ6ZUbAN7AuAfO/0yhM4e46ZWybcKq09JC1nU6KxjR1b7ia
	 EY1HzyhqM+QpaM6ee0SGpDFdEb+RDSGrr18kK5zb+u2omtsw+IzjVHlBVjd7heV/9ZIlu
	 O7cMNJJ4YYiYNvgPMVuodZY7PKZKhyGLiKNHqSEhig/UaYK9FQLaGPRC5dbe3cLBwmVqw
	 76Ragz0i51RE0ccGb1zcZseqh4F1zzUrgSY54ipPngRF4nTyTRvjzYZC3cKo6E4DpMNrW
	 Mid/EAEtSjRnzjYEUJHnPuTUdQ/iAe1x4xhgWuULaksEHuGqvZzkotqnDN+djcUyBWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5VH6D4P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188FB606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5VH6D4P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A963B1F000D9;
	Sun, 20 Dec 2026 11:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766739;
	bh=ZeE2r2CnalAdzqQu/iuGRJTtr+B8RPUx0D6ZH4mRyJE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M5VH6D4PYVZIPtisVEMtegykeXsmB75QCXwMWubeuCggy+1SZL0siuJ0Qv4NT5kAs
	 byG5gD0vch8ELQL9jwycDdAjbJCE7MFqqOZUNuxnKE2rlngje3mYJHXjmQ80t9oQH+
	 F6VosC8RQW4u1re6pPs3zt5GIG7DU1TODEHpaxoy1QChozznOxC5D5Uh2/3FcO9hZI
	 ysvUonXnMs1Nprk884O/oerbWVIr8c85z/ziljERRQ8WvvFzEEZAzN39cSvbkOmOzi
	 KHln81T1cklH/RjtS2JiqUr/6Z/yWbl3jN6kGZP1bIpeub6mv0YmaeDjRoaPaML35C
	 cCsNj6cFaNsuQ==
Subject: Re: [PATCH mptcp-net v6 01/15] mptcp: pm: userspace: lookup: match
 port in priority
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sun, 20 Dec 2026 11:38:59 +0000
Message-ID: <179776673921.3145.89189033383094946@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-1-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-1-97023dab5c3e@kernel.org>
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

- [Low] Concern (discarded by baseline verification; kept only because
  requires_validation=true): after this patch,…

--

mptcp: pm: userspace: lookup: match port in priority

This changes mptcp_userspace_pm_lookup_addr() to prefer the entry whose
port exactly matches the requested one. If there is no exact match, it
falls back to the first entry where one side has the port set to 0.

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
> +
> +			if (!wildcard && (!addr->port || !entry->addr.port))
> +				wildcard = entry;
> +		}
>  	}
> -	return NULL;
> +
> +	return wildcard;
>  }

[Severity: Low]
Could this cause MP_JOIN to be rejected on a bisection point between this
patch and the next one in the series?

With this change, a lookup for A:Q no longer matches an entry for A:P when
P and Q are both non-zero and different. In that case,
mptcp_pm_userspace_get_local_id() now gets NULL back and falls through to
the append path:

net/mptcp/pm_userspace.c:mptcp_pm_userspace_get_local_id() {
    ...
	entry = mptcp_userspace_pm_lookup_addr(msk, &skc->addr);
	id = entry ? entry->addr.id : -1;
    ...
	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
}

In this tree, if the list holds an id 0 entry with a different address,
the id_match check in mptcp_userspace_pm_append_new_local_addr() matches
it, because both IDs are 0:

	id_match = (e->addr.id == entry->addr.id);
	if (addr_match || id_match)
		break;

The loop then breaks with addr_match false and id_match true. Neither
branch below it is taken, so the function returns -EINVAL.

The following patch in the series, "mptcp: pm: userspace: properly handle
the ID0 case", changes this check to:

	id_match = needs_id ? addr_match : e->addr.id == entry->addr.id;

That removes the -EINVAL path. At the end of the series, the only
remaining effect is that a new ID gets allocated for A:Q. This matches the
commit message and how __lookup_addr() behaves in the in-kernel PM. The
concern is therefore limited to the intermediate state.

Since v5 moved this patch first for bisection, would it be worth checking
whether the two patches should be ordered or squashed so that the
intermediate tree cannot reject the join?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e%40kernel.org
