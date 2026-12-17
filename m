Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494846;
	b=AlEF+mKfGz1gONHJZvdobupzUR6yjxpTYg+1VUplcHilfTMCbzNzI3EfVJNw1vJ885Xh
	 MVjklswedyBKUq43sbSK202l5POT9mo0AvVavOzXtoG7f+hlqaFH0eRcsuAHPRM2HFxso
	 nmcNjngERG0vSSYTYrTPIKPMXsHVcHDvzysriHF/c9LTi4YOq6whCVpvgJwD2ks/RNys4
	 2fs1pe62MNSGGcdHNos0u3WvVSKuka2gKycoaGlA/+CzgbVlHLqIKOuTTPJ6H9xXBRtMW
	 AVrAkLcFe9fU1axfUAj6JteFRy7lx8f1mdi1BqPYvL2bDI6uxGUE9WPY8u/dDkelKcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eIhPzM+vwjbRzB+aquJwehhf4ShqDEKnTy+lRHUexW8=;
	b=UwsRsOHL/wlUVpWZSbGtq9srIxVJkDHLEgQVXdKFdw6RBuYTKp5c3k8DJ8gkrCk52v3G
	 uuH7tMWeTPHPsyKf3R163lO1DCafjS86hSb/ZHh8dM5yuLL/aEpl6Dczxp9PwN4PUdPux
	 hWm+la/1YwVv9t6BXFa2+l0qqTCKSMRlTfQU9YWKhW73fUvC1piH/pV+rVs/DnJjchSVG
	 L0OBaWHsVnauDfDXKqwTBPtJQXg4gDLMMTLJ5nXzsqO2bS2lclEwPmzHE8pr7O2vGyAQK
	 1+Ff+TwuTewBgr4aRfzkhOSm6ZHgAwfPwDcZCJaqBE/jLfdKY4NHmCO7w4S1Rg9pJBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qi8rfQOi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B5E606A31D
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 08:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qi8rfQOi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3CE31F00936;
	Thu, 17 Dec 2026 08:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797494845;
	bh=eIhPzM+vwjbRzB+aquJwehhf4ShqDEKnTy+lRHUexW8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qi8rfQOij4GkpPvdewZJ3dX5+z4rW7rtx37wWBwUboy7rv2XiUkNb2C8ODNehWy/7
	 RyxnTuAitn/Rmq2pNJkZzMgt5366jGQd1BMSZ1DaZvggnVx4C4vHSQJNixnfmyc9qd
	 zdymBaIagSnH2GH6e4LmcBlSovRPf7FSL3T6usDLyg3cIoFtoez4+xW/YhvQGLFn9F
	 H6QW/a2tcEfcSOZ38qWoi80RdS12sS+VU7nT53Q7y42onRGi4UjO315iGoQEEh47qD
	 ZweNukFiIyo3dfvYrA5OBilpMruVFYZkUohe7caBbT3getLf+xx+8GTZZMtSgd03t5
	 GX92OAppFgAsQ==
Message-ID: <sashiko-outbox-274752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] ipv4: ignore ICMP errors for IPv6 sockets that
 never send IPv4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Juan Agustin Niccolini" <juanagusnicco@gmail.com>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261216080634.11985-1-juanagusnicco@gmail.com>
References: <20261216080634.11985-1-juanagusnicco@gmail.com>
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
Date: Thu, 17 Dec 2026 08:07:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ipv4: lockless double-read race on sk_v6_rcv_saddr in
  inet6_sk_no_ipv4_addr()
--

commit 72c7595b3d5297bda279beb76848e0d042471061
Author: Juan Agustin Niccolini <juanagusnicco@gmail.com>

ipv4: ignore ICMP errors for IPv6 sockets that never send IPv4

This patch makes tcp_v4_err(), udp_err(), and __udp4_lib_err_encap()
ignore ICMPv4 errors matched to IPv6 sockets that only send IPv6, and
skips non-IPv4 cached routes in ipv4_sk_update_pmtu().

Link: https://lore.kernel.org/netdev/avFvW7nn7GIZmZ-a@v4bel/

> diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
> index a736f0483f22a..10fb54148d743 100644
> --- a/net/ipv4/udp.c
> +++ b/net/ipv4/udp.c
> @@ -859,6 +859,17 @@ static int __udp4_lib_err_encap_no_sk(struct sk_buff=
 *skb, u32 info)
>  	return -ENOENT;
>  }
> =20
> +static bool inet6_sk_no_ipv4_addr(const struct sock *sk)
> +{
> +#if IS_ENABLED(CONFIG_IPV6)
> +	return sk->sk_family =3D=3D AF_INET6 &&
> +	       !ipv6_addr_any(&sk->sk_v6_rcv_saddr) &&
> +	       !ipv6_addr_v4mapped(&sk->sk_v6_rcv_saddr);
> +#else
> +	return false;
> +#endif
> +}

[Severity: Low]
Can inet6_sk_no_ipv4_addr() race with concurrent updates to
sk->sk_v6_rcv_saddr?

udp_err() and __udp4_lib_err_encap() call inet6_sk_no_ipv4_addr() under
rcu_read_lock() without the socket lock, reading the 16-byte
sk->sk_v6_rcv_saddr twice with plain loads.  On an already-hashed
dual-stack UDP/IPv6 socket, user context holding lock_sock(sk) updates
sk->sk_v6_rcv_saddr with plain writes in __ip6_datagram_connect(),
ip6_datagram_dst_update(), and inet_reset_saddr():

CPU0 (user)                      CPU1 (softirq)
__ip6_datagram_connect()         udp_err()
  lock_sock(sk)                    inet6_sk_no_ipv4_addr(sk)
  ipv6_addr_set_v4mapped(...)        !ipv6_addr_any(...)
    /* 4 plain 32-bit stores */      !ipv6_addr_v4mapped(...)
                                       <-- torn read / data race

This is a KCSAN data race, and a torn read across the two checks during a
transition between :: and a v4-mapped address can spuriously drop a valid
ICMPv4 error.  Conversely, seeing :: right before a native IPv6 connect
allows udp_err() to deliver sk->sk_err without rechecking under the lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080634.1198=
5-1-juanagusnicco@gmail.com?part=3D1
