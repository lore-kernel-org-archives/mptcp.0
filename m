Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591325;
	b=XGsbql/d18nYZEqd27jrX9t/7D4Jc0pNmX6UtJ+s8N9CmikEO1MC8VIq1xD6ndJic1b4
	 V//JBeoHZmwOueZJ2HTfJqpxoAl8GLnVV9qg+jnJZhHFqparKkyKyVpBC/DqiVOrrZ2f8
	 +37y0n326PiezwHNQkIdv+ZidPmOOxA3HWk5cR8t/3pngx3izIJu6XNW+2vDuB0ChSMpm
	 kpXXxL7+6uL4WVQut9nhPgTtJRizimmBgV5KK2jjqdIeQdT7f1MTI3OAnur9R9bSXqxYD
	 vKz2dlbbRN7hzE7jvpwr64Gzqh1Z1u049jRcnGibz6Fmt0Vp0o4kvtFfCx8YTcgF/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591325;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MzaRreSDSfZ776wjJkYjdbC2H/A5xBxhMgYyaad5IpE=;
	b=akkXSyw51h0SJmm8o+qFaG0ems42q+UG9QB9QoUdz+xY2crAerzeIG0h+7PTXyqUf2sr
	 HSs8JRj+67xOFlC6cRHSulvK8mEeLdGxkYa7Q2VxS1PRGfCy+OigYcUyAtX+a7GZpDriQ
	 X3mHaw3UCypgTeDWqkL7WgSET8UQMFxEBRvJBoeSLTgNxPpFxztZajWM1iG/Qrz7jzjyB
	 mU3D0LIrFFgIPlhbJKxx1yPpnMlCidEQmWr+CnBaHoJf6s2nbTdaQ2R3JZB05tWR0J8xr
	 uMlZHiDtM6iEsEy8WmOKiPTxgiUAx7527zmxkHaGQpKNGSoGgIB7VvL55FnYXJhL4bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmG3l9G0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E961B606A31F
	for <mptcp@lists.linux.dev>; Sun,  6 Dec 2026 21:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmG3l9G0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9CC1F0093B;
	Sun,  6 Dec 2026 21:08:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591324;
	bh=MzaRreSDSfZ776wjJkYjdbC2H/A5xBxhMgYyaad5IpE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PmG3l9G0HYv1oAPYfJGhbtlswn/vdTMK3rWUxayKh3mxuhNcn/l9xEeVpgdWGEWMK
	 A2aTkj9pLpK8l8oHzH7yNO0F55B57OKbm3U5qbMETu3y+urQJk4NUYPKqbyalIbywC
	 2ETIOHdIwmzEIJ1Jzivl8wWlLX+/AGcWYjDmMhAIodZtN6gPqzD8DqFYnFp27PH3wS
	 Qe6mQHOtyPq2mNHvufL+kuNwhb7G8hS3xaq9eonuh4mx5sfUW9NZbPmYF7sn1IRub7
	 GEVuFEgRCrO6c2/B+zUeuHqHKFXYDplAVuTAKWq4K/xhK0zwIxjc7wlC1+OioWdY3H
	 zVR+OEwF3IfcQ==
Subject: Re: [PATCH mptcp-next v12 1/4] mptcp: track app-limited state in
 mptcp_sendmsg
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Sun, 06 Dec 2026 21:08:43 +0000
Message-ID: <179659132376.3145.16403483281708613541@kernel.org>
In-Reply-To: <605d991d94090eda7a72b085b85cacfd76ec7c26.1796455402.git.tanggeliang@kylinos.cn>
References: <605d991d94090eda7a72b085b85cacfd76ec7c26.1796455402.git.tanggeliang@kylinos.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp: wait_for_memory in mptcp_sendmsg() drops app_limited
  before copy
- [Low] The commit message lists the MPTCP-level app-limited conditions
  as "(write_seq == snd_nxt, no pending dfrags, no pending…

--

mptcp: track app-limited state in mptcp_sendmsg

MPTCP sends bypass tcp_sendmsg(), so subflows never get the
application-limited marking that rate estimators such as BBR use. This
patch adds mptcp_rate_check_app_limited(), which makes the app-limited
decision at sendmsg entry. The decision is passed through struct
mptcp_sendmsg_info to mptcp_sendmsg_frag(), which then calls
tcp_rate_check_app_limited() on subflows whose transmit queue is drained.

> Add mptcp_rate_check_app_limited() to check the MPTCP-level conditions
> (write_seq == snd_nxt, no pending dfrags, no pending retransmission or
> recovery) at sendmsg entry.

[Severity: Low]
Is this list of conditions complete? mptcp_rate_check_app_limited() in
net/mptcp/protocol.c also gates on the MPTCP send window:

net/mptcp/protocol.c:mptcp_rate_check_app_limited() {
    ...
	app_limited = !test_bit(MPTCP_RETRANSMIT, &msk->cb_flags) &&
		      !(msk->recovery &&
			before64(msk->snd_una, msk->recovery_snd_nxt)) &&
		      (__mptcp_check_fallback(msk) ||
		       after64(mptcp_wnd_end(msk), msk->snd_nxt));
    ...
}

On a non-fallback msk with wnd_end <= snd_nxt, the helper returns false.
No subflow then gets tcp_rate_check_app_limited(), even when the
application is idle.

The fallback exemption is also undocumented. After fallback, msk->wnd_end
is no longer kept up to date.

mptcp_sendmsg_frag() also skips the marking for zero window probes, and the
message does not mention this either:

	if (info->app_limited && subflow->check_app_limited &&
	    !zero_window_probe) {

The code looks reasonable. Could the commit message list the send window
condition, the fallback special case and the zero window probe exclusion?
That would make it clear that window-limited connections are excluded on
purpose.

[ ... ]

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -2223,7 +2266,8 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  
>  wait_for_memory:
>  		sk_set_nospace(sk);
> -		__mptcp_push_pending(sk, msg->msg_flags);
> +		__mptcp_push_pending(sk, msg->msg_flags, app_limited);
> +		app_limited = false;
>  		ret = sk_stream_wait_memory(sk, &timeo);
>  		if (ret)
>  			goto do_error;

[Severity: Medium]
Can the entry-time decision be lost here before anything is pushed?

Consider a blocking sender whose SO_SNDBUF is smaller than the path
BDP. Each sendmsg() enters with msk->write_seq == msk->snd_nxt and
mptcp_send_head(sk) == NULL, but the unacked dfrags are still charged
to sk->sk_wmem_queued. mptcp_rate_check_app_limited() returns true and
sets subflow->check_app_limited. On the first loop iteration
mptcp_send_limit() returns 0, so we jump to wait_for_memory with
copied == 0. The same happens if mptcp_page_frag_refill() or
sk_wmem_schedule() fails on the first chunk.

At that point __mptcp_push_pending() has nothing to send: its loop
exits immediately because mptcp_send_head(sk) is NULL, so no subflow
is locked and mptcp_sendmsg_frag() never runs. app_limited is then
cleared, and every push after sk_stream_wait_memory() returns passes
false, so tcp_rate_check_app_limited() is never called for this
sendmsg(). In the steady state described above this repeats on every
call, so the subflows are never marked app-limited for the rest of the
connection.

Plain TCP does not behave this way. tcp_sendmsg_locked() calls
tcp_rate_check_app_limited() before it can reach wait_for_space, so
tp->app_limited is already set when the sender sleeps. The packets
sent after wakeup are then sampled as app-limited. With this patch,
tcpi_delivery_rate_app_limited stays 0, and BBR treats the rate
samples from these send-buffer-limited flights as if the network were
the bottleneck. That can cause an early STARTUP exit or a bandwidth
underestimate.

Should app_limited only be cleared once a push has actually reached a
subflow? Or should mptcp_rate_check_app_limited() be evaluated again
after sk_stream_wait_memory() returns, since the msk lock was released
while sleeping and the retransmission state may have changed?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796455402.git.tanggeliang%40kylinos.cn
