Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872127;
	b=Lp0EarHiEhDiYX8QbpHujXirQOr+Fw1yKtmK2S4H8/NQM5ANDiSrF+fqr1WxPJ9ljsBF
	 SmQ4ib1rPuaa8SLfGlWCBX0nAy48uag1Ox/fgQt8NGJXZihHzB9aOcr22gNXfB6agi6ei
	 l9akkP2YSNkjI98ux7jNg4Eklq2bTaRoXbpwAdr4QG5IV+dWcnltJgmR/h5WfA3QmTJI6
	 F0iOe6kTzCxw83IFoyX6SdgTMYfRrSj+1sjY5qiteAYrq+jA996sPKC9jY1oQx/nBXYC1
	 /t8lAH/5QMRQ74gv9itpg/pJZbtV6pCEvh89LUdPDlYIXyrXvIX/jXwO7FpnPH6nRMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CsywHzTynYbUweL2/b68++1ASSK8nU508tXwjix5XgQ=;
	b=0yQ9NDk9FTXMvnveemSvQpr8JDK6rskh0uotAq2rD6B3gmhj7PxMlAgRLouNR1lwK+Lp
	 uhSAcxocUSbdpZ8KhpnErWxrA3QLe53VOyYqfzHKqyxyOsLikBYlis/t4ajr2Mk1NLwf4
	 GN+DUeccizeqIs6mVngCNRYu18Oiqm17g/ju0gfet7olsNztKNvu+uI9wKbFlNqNLrC6Z
	 KaRsvzH8dcv0yjYxiK7uYRKSi5E8dJtXfA/0V6umdRkFABkR5aWTEpF/1qCQQhFcA6aWA
	 0s7KC1TPVj0aw4MQscFVeNN0WBTN5q4BHMAlAAAMITHFfYePXRPNHPeYYK+Cb1ra24Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ha4XXjuw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D30A606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 16:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ha4XXjuw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0638D1F000D9;
	Mon, 21 Dec 2026 16:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872127;
	bh=CsywHzTynYbUweL2/b68++1ASSK8nU508tXwjix5XgQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ha4XXjuwjQpx8OVquxBEuKt/nvP1Nu+kpMKSwVO2CSvc2HgjSOJd76vsT+ALmU90u
	 8USiuatETJxq0mJVXdGqK+f0rleK+E+EQg4A0xMzvP8ZSCC3wtkCzFfYYCSn8gNdU5
	 2YM6F7BP4ABGza7sAXl3l3Lbs1zB7vSoWO/9WoCiYuyp7Iw6jTwcPgUTDaPKyUipF3
	 ZuxCalat4QmuqcpSxtL0DXioReXoT4VmqyjNW5eIDDR0syPkTxyxgMQ5IfUmhGQpdd
	 PLOGIReNaa2UWo98wKmclgtIvQoiusIjBFOAUlOj6yXjdNHH4nMkTul2mzLp0qj/Sr
	 TbWf5edHi/Smg==
Message-ID: <sashiko-outbox-281969@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net] mptcp: pm: fix ADD_ADDR timer marked done
 while re-armed
Reply-To: sashiko-reviews@lists.linux.dev
To: Sergio <alb@metnir.com>, "MPTCP Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261221-mptcp-pm-add-addr-timer-done-v1-1-bdf5072c3267@metnir.com>
References: <20261221-mptcp-pm-add-addr-timer-done-v1-1-bdf5072c3267@metnir.com>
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
Date: Mon, 21 Dec 2026 16:55:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: unnecessary timer_done locking based on unreachable
  sk_free() path
--

commit df7970bf48c61e1d6373e56d6399b5099d601a28
Author: Sergio <alb@metnir.com>

mptcp: pm: fix ADD_ADDR timer marked done while re-armed

This commit takes msk->pm.lock in mptcp_pm_add_addr_timer() and checks
timer_pending() before setting entry->timer_done, serializing it against
re-arms from the userspace PM.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index 1d114e3b3284d..860ac277a1521 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -425,11 +425,16 @@ static void mptcp_pm_add_addr_timer(struct timer_li=
st *timer)
>  		mptcp_pm_subflow_established(msk);
> =20
>  out:
> -	if (timeout)
> +	if (timeout) {
>  		sk_reset_timer(sk, timer, jiffies + timeout);
> -	else
> +	} else {
>  		/* if sock_put calls sk_free: avoid waiting for this timer */
> -		entry->timer_done =3D true;
> +		spin_lock_bh(&msk->pm.lock);
> +		/* the userspace PM can re-arm the timer under pm.lock */
> +		if (!timer_pending(timer))
> +			entry->timer_done =3D true;
> +		spin_unlock_bh(&msk->pm.lock);
> +	}
>  	bh_unlock_sock(sk);
>  	sock_put(sk);
>  }

[Severity: Low]
Can entry->timer_done be removed altogether instead of adding pm.lock
and timer_pending() synchronization around it?

sock_put() -> sk_free() -> __sk_destruct() only invokes sk->sk_destruct()
(inet_sock_destruct() or inet6_sock_destruct()), never
sk->sk_prot->destroy() or mptcp_pm_free_announced_list().

Every caller of mptcp_pm_free_announced_list() goes through
mptcp_destroy_common() from mptcp_disconnect() or __mptcp_destroy_sock()
-> mptcp_destroy(), in sleepable context under lock_sock(sk) with a live
socket reference.

Dropping entry->timer_done and unconditionally calling
sk_stop_timer_sync() in mptcp_pm_free_announced_list() fixes the
userspace PM re-arm use-after-free without the extra pm.lock acquisition,
the inaccurate sk_free() comment, or the unlocked read of timer_done.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-mptcp-pm-a=
dd-addr-timer-done-v1-1-bdf5072c3267@metnir.com?part=3D1
