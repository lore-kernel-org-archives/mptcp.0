Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657169;
	b=AyhJI6EuQOJ50zVmH/gGQZELzTs+3ycS6VM+rZetJVctiSjz+yMcAwVSyllq0/kFTnro
	 i5HXp7W8xtzrlNCLj/NS7xhIH8NxkiTlpj3VkC/kMgsyDmvU751IJAAp5RUHO2lyzK9OA
	 xOOqfIydHh330+zRTelpbNOZuwN3UbfCyfnqxzyfKeUOgbAi/ofup3oggbz0JLEqcjcnU
	 Lx4f32M/wdkaT2ap4P6jnHNuy/LcoBC0+bdBoLi8ioZkb8SXoAcPLShUGOLKmXO1UxZR9
	 X9MueLGZzZoYiAKrMjPpwHi+FTEqYt/1LRkTGhcVF+sbNHKXWOL0wLXvO/BUE5gvHOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ujle5WNht7CYR5slT/xehFEn+SX6qt5wJcXyTl+hStc=;
	b=ColsoBkBn4UwcDEkbCzqNsF99mc9UQTT9eIUVfKdZMGA5c5dVG9SbHdIsvLGGH5KEPJx
	 6Ldy+QmQNAV+GyBqdqotolH8KIPFpmXX9AZB6y820jNHtq5zYQHZ9Lm9946F5IMb/oS36
	 Ws0t8Z8suCZE5fURg5RjSVSkvy5BEbNv0Lptd1SJuNsuF5BlKVqSYl8XShhH7pRvnC272
	 etzErCIsK69RckjWWM9XTKA4YXsN4Wml4H8/Byvr+jYYIIN0USvePdDY5p87D40fGlv3B
	 Qj6pUK+rDIS+Ymj/vubQEFhgLoItd/ns1800RVgkt54bcQV3+Pd0c7KeENiPLSQZfRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRBllR1i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFB8606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRBllR1i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB6481F000DA;
	Wed, 30 Dec 2026 18:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657169;
	bh=ujle5WNht7CYR5slT/xehFEn+SX6qt5wJcXyTl+hStc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iRBllR1i3KOV7szrEkP3+3BC9vPx5buPdzH+YwhKglyTJMM0Ai6sJT9NeBfBfRZ/p
	 oO3nP6VuUEI/4wQORzeH5vkMTKpDL9f+apkYHlrYeqZ4SclSDKpf2SyVTQKQ/aERyD
	 6Fz6mR9spL6ppiTmJBrnS0KDF/Hk+/vLm+ZZRWVn1rEBMVUWg0HiqA4aoW7lUe+OH0
	 yiw8H+OYHnr3QI5ISoZQdKSGVbtHDAeu47gi4BwYDlk96nLcGRY9bDc0gPv7RVLxdK
	 KKGmcAyEbMveBoPeo3wl0s6K7TVJRQw8e6gBl5w9phy/4UnQsO+bwRwYmS8UccmHUg
	 EMlkvqhodgtBA==
Message-ID: <sashiko-outbox-293226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v11 01/21] mptcp: pm: userspace: lookup: match
 port in priority
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-1-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
 <20261230-mptcp-pm-userspace-id0-case-v11-1-22f201fcdea3@kernel.org>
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
Date: Wed, 30 Dec 2026 18:59:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: unauthenticated MP_JOIN SYNs inject port-0 entries in
  userspace PM
--

commit 16c297890ef151ffd7f14f336f3e3af496f7090e
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: lookup: match port in priority

This commit changes mptcp_userspace_pm_lookup_addr() to prefer exact port
matches before falling back to port-0 entries, and moves the lookup and
port-0 wildcard creation for kernel-requested local IDs under the same
pm.lock in mptcp_userspace_pm_append_new_local_addr().

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index ca501078ace7d..76aed0340d246 100644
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
> @@ -58,11 +64,21 @@ static int mptcp_userspace_pm_append_new_local_addr(s=
truct mptcp_sock *msk,
>  		ret =3D -EINVAL;
>  		goto append_err;
>  	}
> +
> +	if (needs_id) {
> +		e =3D mptcp_userspace_pm_lookup_addr(msk, &entry->addr);
> +		if (e) {
> +			ret =3D e->addr.id;
> +			goto append_err;
> +		}
> +
> +		/* Same ID for all the subflows using this address */
> +		entry->addr.port =3D 0;
> +	}
> +
>  	mptcp_for_each_userspace_pm_addr(msk, e) {
>  		addr_match =3D mptcp_addresses_equal(&e->addr, &entry->addr, true);
> -		if (addr_match && entry->addr.id =3D=3D 0 && needs_id)
> -			entry->addr.id =3D e->addr.id;
> -		id_match =3D (e->addr.id =3D=3D entry->addr.id);
> +		id_match =3D !needs_id && e->addr.id =3D=3D entry->addr.id;
>  		if (addr_match || id_match)
>  			break;
>  		__set_bit(e->addr.id, id_bitmap);

[Severity: Medium]
Can unauthenticated MP_JOIN SYNs now permanently inject port-0 entries into
userspace_pm_local_addr_list?

In subflow_check_req(), subflow_token_join_request() ->
mptcp_pm_get_local_id() -> mptcp_pm_userspace_get_local_id() runs before
unannounced ports are rejected via subflow_use_different_sport() and
mptcp_pm_announced_has_ssk(), and before HMAC verification.

If the daemon registered only a specific-port entry for an IP without a
port-0 entry, an MP_JOIN SYN carrying msk's token on another listening port
now misses mptcp_userspace_pm_lookup_addr().
mptcp_userspace_pm_append_new_local_addr() then zeroes entry->addr.port and
appends a new (IP, port=3D0) entry before subflow_check_req() rejects the S=
YN
with -EPERM.

That entry is never removed, consumes sk_omem_alloc and an address ID, and
causes later daemon requests registering (IP, port=3D0) with a chosen ID to
fail with -EINVAL.  Previously, the lookup ignored ports and matched the
existing specific-port entry without inserting anything.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-pm-u=
serspace-id0-case-v11-0-22f201fcdea3@kernel.org?part=3D1
