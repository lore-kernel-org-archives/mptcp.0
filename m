Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812481;
	b=PyohuWVx9um49RC/r1+up+vaQy82x2jvDvCK3D1jHpn7rdHmlrEX+4xCVbOBhk8NQh1b
	 +7V1v0BG1jyXgs17siZwOInfQGX6/xh5vSUwxDeN4NUulOl2FpnWr0/gn6Z6JeBj98hmu
	 eKopwiVKnNCuyYp95f8ce+99CtFxOUSrYugsUGa9qYGiEwXZ20l9mRA50llA8QvrL3lSo
	 nSmTITyroCrH6tZCy2lSRobIBJj7tEpIvhmY4zntU87snUnnysTkZu3bu6LrbTFsmBbL8
	 2cuBdFiybcGi2xfy/d2sOqK9iWblzlsBzsnrpZc6/o8BIhKmhoCxpUEwYdsWPZGT0YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YqF5Bvg0kFH/fzM0mqAWKM0lSqL2OXLmQY0BQfnCtpM=;
	b=fsYbi4Qk4uJ5J5eRy0Igt4pmQI9fHlzzLJdL4jG8T5l40hxvLiEgsSFFGmyWlkvJpaeA
	 48WbbsZM7/AeRkTWH7RPrLYi6C8a6UZkw6CUGy3sZavc85GFP2SkjK+M7QZnYmlMenRcS
	 XZ4zEiScTd22G8f/HAEnUwicG+rbaqUUdD6NlUjkkDPbz9W1wmho5N5usvj8iLq4XSy66
	 9xemmtldqIowG8eMFZyD3CGCtYri9Ct0SxG/EHbscshtUVJe5g4LLmRhXq8L7nxbmR2ah
	 sQExYySRG/Av3lf3QzBqo5oSaEaKcHSdLpvA1xAPj+1OaydaL0NO0FHmx72Qm+gfJWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrWvDJto;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF7F606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 10:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrWvDJto
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 666A41F0092B;
	Wed,  9 Dec 2026 10:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812481;
	bh=YqF5Bvg0kFH/fzM0mqAWKM0lSqL2OXLmQY0BQfnCtpM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IrWvDJto4H0tVn1VIDbSkjzUUN8lFwOqbe03s80OSVfyGJok9g4LIzQ2gkr7Jhj8s
	 N03dAhUvRLLljUAjTGFZ0FtzCHrCokt2E3Tpe9PIdS58ZHb4P9Y3ZEnLaTkZaCKhZ0
	 DEcl+EwEfIjeVBSETJPbGj5fCZt9fZZ6Qx+FezsPqgYUDB9d1vNs5A6ZyMaWstis7w
	 p+etO3vF3CkaC7zYVYvwlBWC1OH8XDhU+wjEA/YHSLrNegsC0QFAyPVSTVELSS4Kb5
	 xVFZnu/Si/38n89mA3tPr7f5JKNlCwRw7QaSwQ9PLSME42pC48nJbPqPUlSWtTNO+E
	 AyD6wkB0g1Mpw==
Message-ID: <sashiko-outbox-258521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v14 11/11] mptcp: forward ICMP errors to the
 msk error queue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <4dba76b39aec67849747f852c0c6cb708597a12a.1796808587.git.tanggeliang@kylinos.cn>
References: <cover.1796808587.git.tanggeliang@kylinos.cn>
 <4dba76b39aec67849747f852c0c6cb708597a12a.1796808587.git.tanggeliang@kylinos.cn>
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
Date: Wed, 09 Dec 2026 10:34:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: fallback setsockopt() fails to purge parent
  sk_error_queue on RECVERR=3D0
- [Low] mptcp: race in mptcp_setsockopt_recverr() leaves ICMP skbs on
  sk_error_queue
--

commit 8bfdac16d09b7b890e66bfb42483b38e53f36780
Author: Geliang Tang <geliang@kernel.org>

mptcp: forward ICMP errors to the msk error queue

This commit forwards SO_EE_ORIGIN_ICMP and SO_EE_ORIGIN_ICMP6 skbs from
the initial subflow to the parent msk error queue when RECVERR or
RECVERR6 is set on the subflow, and documents this behavior.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 5bb876bc93be9..2d6bc5e7944c6 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -920,12 +920,29 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *ms=
k)
>  	return moved;
>  }
> =20
> -static bool mptcp_errqueue_skb_forwardable(const struct sk_buff *skb)
> +static bool mptcp_errqueue_skb_forwardable(const struct sock *sk,
> +					   const struct sock *ssk,
> +					   const struct sk_buff *skb)
>  {
> -	/* Subflow-level ICMP errors are dropped: the legacy RECVERR ABI
> -	 * cannot convey their per-subflow peer identity.
> +	u8 origin =3D SKB_EXT_ERR(skb)->ee.ee_origin;
> +
> +	if (origin =3D=3D SO_EE_ORIGIN_TIMESTAMPING)
> +		return true;
> +
> +	/* TCP queues ICMP errors for failed handshakes. Only the initial
> +	 * subflow's SYN was sent to the peer specified by connect().
>  	 */
> -	return SKB_EXT_ERR(skb)->ee.ee_origin =3D=3D SO_EE_ORIGIN_TIMESTAMPING;
> +	if (ssk !=3D mptcp_sk(sk)->first)
> +		return false;
> +
> +	switch (origin) {
> +	case SO_EE_ORIGIN_ICMP:
> +		return inet_test_bit(RECVERR, ssk);
> +	case SO_EE_ORIGIN_ICMP6:
> +		return inet6_test_bit(RECVERR6, ssk);
> +	default:
> +		return false;
> +	}
>  }

[Severity: Medium]
After early fallback, does disabling IP_RECVERR or IPV6_RECVERR leave
already-spliced ICMP errors stranded on the parent sk->sk_error_queue?

When __mptcp_tcp_fallback() returns ssk, mptcp_setsockopt() delegates
directly to tcp_setsockopt(ssk, ...), bypassing mptcp_setsockopt_recverr().
do_ip_setsockopt() and do_ipv6_setsockopt() then call
skb_errqueue_purge(&ssk->sk_error_queue) without purging
sk->sk_error_queue, so EPOLLERR stays asserted and recvmsg(MSG_ERRQUEUE)
keeps returning stale ICMP errors.

In addition, because sk->inet_flags is not updated during fallback,
mptcp_disconnect() can leave getsockopt(IP_RECVERR/IPV6_RECVERR) reading
the stale bit on sk while mptcp_errqueue_skb_forwardable() checks the
opposite bit on ssk on a subsequent connect().

[Severity: Low]
Can disabling IP_RECVERR or IPV6_RECVERR race with an arriving ICMP error
and leave an error skb on sk->sk_error_queue?

mptcp_setsockopt_recverr() calls ip_setsockopt(sk, ...) or
ipv6_setsockopt(sk, ...) before taking lock_sock(sk) and propagating the
option to subflows, so RECVERR/RECVERR6 stays set on ssk after
sk->sk_error_queue is purged:

CPU0 (setsockopt)                  CPU1 (<softirq>)
mptcp_setsockopt_recverr()
  ip_setsockopt(sk, ...)
    clear RECVERR on sk
    skb_errqueue_purge(&sk->...)
                                   subflow_error_report()
                                     __mptcp_error_report(sk)
                                       __mptcp_subflow_splice_errqueue()
                                         inet_test_bit(RECVERR, ssk) =3D=3D=
 1
                                         sock_queue_err_skb(sk, skb)
                                           <-- queued after sk purge
  lock_sock(sk)
  mptcp_setsockopt_all_sf()
    clear RECVERR on ssk
    skb_errqueue_purge(&ssk->...)
  release_sock(sk)

After setsockopt(..., 0) returns, the ICMP error remains on
sk->sk_error_queue, keeping EPOLLERR set and returning a stale error to
recvmsg(MSG_ERRQUEUE).  Purging sk->sk_error_queue again under
lock_sock(sk) after mptcp_setsockopt_all_sf() when val is 0 would close
this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796808587.gi=
t.tanggeliang@kylinos.cn?part=3D11
