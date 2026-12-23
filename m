Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024684;
	b=PtUOgLxkKuPrzpf7wY10aovwrRv2ohzL+B95Mmc5vzl8i4VUg2Vj9vSPStiZRCAvZpp1
	 82BoIOwxwyumEQvH9SjBcdC2QVzUMTBIMQhIjNPBEphG0Pl9A7iK1RiuXqbRLyJKb1u/S
	 edli+vIPhfyH9LL/bf6Da1htojaKYV15sgmLU3KZD9dgd/PvmSOFfFk+DgXuzfWT/OBuL
	 cp0get4LksXpFaEPr8g/eZDlz3n+q2oJ+xzdGcbr+3f2w3oHZ4KNcJxOs/2AJPTZjep8t
	 KAsy7Ome96juZvRiB6rVZHUJAuAsma52UbqY4of178cwqWdwmXXpT4RLBhjhuFEZehA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024684;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WpLWFjn56fdCreehmIAuJJ49cwy1jJliD37k+DovZx4=;
	b=lVxEfKJAqGaNWu7TNX261tM0q77dRXrrixoztSKqMs1mwmzPH97Ly5u0dK5rZI2JsFdS
	 NVfacbviEzFlTsLvXcJLaEVnfEncEDTI7u4i6hLMYPzk2fN/eQjyr+B9FEW3Uonp2KtOR
	 3lXBg+cAOyV/Bk4S1dWzaZ3ZTA6P6dzBg8FuzQySVl1n3ctpB/BOVSQviaoRX3QvoP4Gm
	 NHw+A8Km0AnTntrV7pLiII1Dq/eGl6bWKE0FSh4btnkpUupqMsHo6oiMVOA2dxu6j1xoz
	 oIwPVxZkUB0oJ3Adht0JmNXuIL0w5zff839ctAtxVHrrLilLT9MP+uWxw4jOxwD8x9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNHm7QY2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEA1606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 11:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNHm7QY2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E87511F000D9;
	Wed, 23 Dec 2026 11:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024684;
	bh=WpLWFjn56fdCreehmIAuJJ49cwy1jJliD37k+DovZx4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lNHm7QY2eq2JsxcicnlPgs7N6x3N88R1lKdaTvS8wPrjwLz94ZzqGx0zjQuyo9Tck
	 OQ1B3f5aodc3y05n5pg1LKrxc9kv7bJmBuI2WxWlB0LgmAQd6SStlH+KQlfdbmGc3Q
	 ve7roVH5gig+d6m7A+SuorWXpWiaULJCZcy7C7Tnmf0ZCnzaYN1xxbZq6A/JDtWFPV
	 QBeBXHBm/cVd4h6fSkzsv2AIqYnJwmlzDyW12a7DQwLBUmvOaK3j9F+QkyTuvj+AxQ
	 DxkdYukgmUjemAf6WWyHDnOvs8V9GQrs0WlzmQiN5Xo0Cy1ucJkSkHS/tH5Uh11Ud7
	 Nthw9Q5anOykg==
Message-ID: <sashiko-outbox-285967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v7 2/9] mptcp: pm: stop ADD_ADDR rtx after a
 fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-2-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
 <20261223-mptcp-reset-mpj-early-v7-2-b2675bf64324@kernel.org>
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
Date: Wed, 23 Dec 2026 11:18:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] mptcp: mptcp_pm_add_addr_timer() fallback exit causes armed
  timer UAF
--

commit f48fcb0616c1437e0742e41b17ae6df5b6609bfe
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: stop ADD_ADDR rtx after a fallback

This commit stops the ADD_ADDR retransmission timer in
mptcp_pm_add_addr_timer() when the connection has fallen back to plain TCP.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index ba4de4a7fd2b7..7d6e02187f988 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -385,7 +385,9 @@ static void mptcp_pm_add_addr_timer(struct timer_list=
 *timer)
>  	pr_debug("msk=3D%p\n", msk);
> =20
>  	bh_lock_sock(sk);
> -	if (unlikely(inet_sk_state_load(sk) =3D=3D TCP_CLOSE))
> +	/* closed, or after a fallback: the ADD_ADDR can no longer be sent */
> +	if (unlikely(inet_sk_state_load(sk) =3D=3D TCP_CLOSE ||
> +		     __mptcp_check_fallback(msk)))
>  		goto out;
> =20
>  	if (sock_owned_by_user(sk)) {

[Severity: Critical]
Can jumping to out: on __mptcp_check_fallback(msk) set entry->timer_done
to true while entry->timer is re-armed, causing a use-after-free of entry?

On a live TCP_ESTABLISHED socket after fallback, MPTCP_PM_CMD_ANNOUNCE
reaches mptcp_pm_announced_alloc(), which reuses the existing anno_list
entry, clears entry->timer_done, and re-arms entry->timer without checking
__mptcp_check_fallback(msk).

Because mptcp_pm_add_addr_timer() now jumps to out: before
sock_owned_by_user(sk) and writes entry->timer_done =3D true without
holding msk->pm.lock, it can overwrite timer_done after the re-arm:

CPU0                               CPU1
----                               ----
                                   expire_timers()
                                     mptcp_pm_add_addr_timer()
mptcp_pm_nl_announce_doit()
  lock_sock(sk)
  spin_lock_bh(&msk->pm.lock)
  mptcp_pm_announced_alloc()
    entry->timer_done =3D false
    sk_reset_timer(..., &entry->timer, ...)
  spin_unlock_bh(&msk->pm.lock)
                                       bh_lock_sock(sk)
                                       __mptcp_check_fallback(msk) -> true
                                       entry->timer_done =3D true
                                       bh_unlock_sock(sk)
  release_sock(sk)

mptcp_disconnect()
  ... -> mptcp_pm_free_announced_list()
    sees entry->timer_done =3D=3D true
    kfree_rcu(entry, rcu)
                                   expire_timers()  <-- use-after-free

When userspace then calls connect(AF_UNSPEC), mptcp_pm_free_announced_list()
skips sk_stop_timer_sync() and frees entry while entry->timer is still
linked in the timer wheel, corrupting timer-wheel state and leaking the
socket reference.

An unprivileged local user can trigger this inside a user and network
namespace, since MPTCP_PM_CMD_ANNOUNCE only requires GENL_UNS_ADMIN_PERM.

Moving the fallback check after sock_owned_by_user(sk) alone does not close
the race if CPU0 releases lock_sock(sk) before CPU1 runs bh_lock_sock(sk).
Rejecting fallback sockets in mptcp_pm_announced_alloc() (or synchronizing
timer_done with re-arms under msk->pm.lock) would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-mptcp-rese=
t-mpj-early-v7-0-b2675bf64324@kernel.org?part=3D2
