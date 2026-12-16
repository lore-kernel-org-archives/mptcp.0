Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441288;
	b=f2JzLIXd/FgFnYPoRavm9ypsRwAzuW46njkxqLGh0Rus/78YfZfBnJE9QIKyKXgFg0O8
	 usR6+RNt2BQTNcrwJATLSI2GHYcv8fjPsxAxb+HADEZf75aT7aXUq4w2V9WDYTSAQQtPo
	 CugQHdQx+ibgXYGXVAEnW+mCEm9myQIR3MrkUsYW6poe3exfX0omATBmK4IfIwOocHi1u
	 tMebuivUtANt1icQMUZGYllIP0NqaqaX9FLuaBazBrPFLQpvBrYBsHKaauHkC+/wrUg/O
	 Z7lITHsJOlyWpM/KaXJzA+igQQI7YpUWw8O60vUFNfxR474e93RUJmxeOybHnYE2VPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441288;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Jy5wsybMPWNJrmniwPlfo8azSRwV87lQ1Yd+E2H3Xb8=;
	b=S9Jvqx3s06eMqYAV90DuPSuZrcTnYILNXJO7kcSoZx9zpwyZZC+OWujfH7KZM+Kl2EkN
	 0LZCmhIXyeu+YUxAz2J5zxgtvU8oWpAGGGqyffUezkb69PwolHMNO4FkaUs2Z800hiWXQ
	 gm2KIRuSljrA1ceXeTcpbdelfgNfVwMkh4nu2ifM6XXVFsy9p5Dx7/5HPBEeyYFu2/Lyr
	 oKA8P9E0elfgtB76Xo5PFLAb29TWfX/U4KyT3cs2WamEp4SIyI2kQxOo8448Dkp+7NTkr
	 Smho9GqVW6mk/XdmTKhpEDj8hZIzj8UlFMKaOpUkp1LTFQLssTEVRr1yAtT2xALqrSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dd3etHNx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74D1606A329;
	Wed, 16 Dec 2026 17:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dd3etHNx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D85F1F01562;
	Wed, 16 Dec 2026 17:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441288;
	bh=Jy5wsybMPWNJrmniwPlfo8azSRwV87lQ1Yd+E2H3Xb8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Dd3etHNxsOpJ9iFpTXqh+O9/JCmqSTh84sKsJe3+jLkv1mv/iwneIjPW1Pm0qYZY1
	 q0vKjbEBIc62aUh5cLJcTNoG7+a+D+Q305N1rRrFGrfhfNRfOAE2WxzHGAoGajhaUr
	 +9H1iml7h8sYln4ORO+hMvT61+p9YD9CwQ44f6gal1G6VfedfaVWM3LZaXxQJdAViD
	 tl39Oi6EVxINhH108HFppjQ7oeiB2G/O17cYB+ogUcWPBtuKo7SlGpqg63BaPLBtbj
	 X+xINBCcWP7ezczvgbTBdcCmHS8U+edwrfW4GTBkSxYEvkYZ2MAI6lfon23/++9UJx
	 z2CSDMi/oYQUw==
Subject: Re: [PATCH net 4/9] mptcp: set SEND_SHUTDOWN on close by an sf error
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dcaratti@redhat.com, cpaasch@openai.com, fw@strlen.de,
 dmytro@shytyi.net, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 mason@kernel.org, stable@vger.kernel.org
Date: Wed, 16 Dec 2026 17:14:46 +0000
Message-ID: <179744128693.3136.14689473162064846215@kernel.org>
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-4-39063154cdfb@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-4-39063154cdfb@kernel.org>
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

- [Low] The barrier-pairing comments in net/mptcp/protocol.c now disagree
  with each other and with the code, which makes the ordering this patch…

--

mptcp: set SEND_SHUTDOWN on close by an sf error

After a fallback to TCP, or during the MPC connection, a subflow error
can move the MPTCP socket to TCP_CLOSE. This patch also sets
SEND_SHUTDOWN in that case, so a thread blocked in send() is woken up
even if another thread consumed the error first. A new smp_wmb() orders
the sk_err store before the sk_shutdown and sk_state stores, as
tcp_done_with_error() does.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 2e74d4adb9234..2507e865e0f5a 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -941,9 +941,13 @@ static bool __mptcp_subflow_error_report(struct sock *sk, struct sock *ssk)
>  	/* a FIN received before still leads to EOF, as with TCP */
>  	if (sock_flag(ssk, SOCK_DONE) && mptcp_pending_data_fin(sk, NULL))
>  		sock_set_flag(sk, SOCK_DONE);
> -	if (ssk_state == TCP_CLOSE && !sock_flag(sk, SOCK_DEAD))
> -		mptcp_set_state(sk, ssk_state);
>  	WRITE_ONCE(sk->sk_err, -err);
> +	if (ssk_state == TCP_CLOSE && !sock_flag(sk, SOCK_DEAD)) {
> +		/* This barrier is coupled with smp_rmb() in mptcp_poll() */
> +		smp_wmb();
> +		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | SEND_SHUTDOWN);
> +		mptcp_set_state(sk, ssk_state);
> +	}
>  
>  	/* This barrier is coupled with smp_rmb() in mptcp_poll() */
>  	smp_wmb();

[Severity: Low]
This isn't a bug, but the comments on the barrier pairing now disagree
with each other. The ordering itself looks correct. mptcp_poll() loads
sk_state and sk_shutdown, then calls smp_rmb(), then reads sk_err. The new
smp_wmb() pairs with that.

The problem is that __mptcp_subflow_error_report() now has two smp_wmb()
calls, and both comments say they pair with the smp_rmb() in
mptcp_poll(). Is only the new one actually paired?

After this patch, every store that mptcp_poll() checks before its smp_rmb()
happens before the older barrier. That barrier now only orders the
sk_error_report() wakeup.

The comment on the reader side in mptcp_poll() still says:

	/* This barrier is coupled with smp_wmb() in __mptcp_error_report() */
	smp_rmb();
	if (READ_ONCE(sk->sk_err))
		mask |= EPOLLERR;

However, __mptcp_error_report() has no barrier. It only loops over the
subflows and calls __mptcp_subflow_error_report().

The notes below the commit message mention the mptcp_poll() wording and
leave it for net-next. The duplicated pairing claim on the older barrier
is new, though: it comes from this patch moving the stores ahead of that
barrier.

Could this use a single barrier, or reword the older comment, and fix the
mptcp_poll() comment at the same time?

The same mismatch is still there at the end of the series, at "mptcp:
continue the last mapping after a fallback".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb%40kernel.org
