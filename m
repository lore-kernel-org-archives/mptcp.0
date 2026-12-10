Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908764;
	b=agEg9VyChML2gRHBKUP5kikAIvZlvVunu5HCvgo4pvf+t8d4RycNNUkmmESVUUs/To4x
	 s7qMCbOoAqoePCPniuTYKNoIxRZFCbZy50JXAskkmqv9vO8o60XxBipe2esiHrfxmkji3
	 Qpo5nhpx5tm+SJKeOcRJO/iCbgLy5aOgUPhlmERWZvdK9Li70mTUb7FG3/WGwbB+T8clz
	 bgthaOsEia2Gyxi7eTcp/IsJM6+zXKpDCpIZ7ZzdBYUe+C8fY4uM7uJUR9JDsbEpvQ3by
	 8g+YsnIZqeuTpt+0MdFGZEyRfBRgCj8QrmkiMYZokCHX4USBfvyekB7+FFfe0OuSJMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908764;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dx18Ck7twH9i6AQqNk0recivXh/gbQ/G7oNc2t72/y4=;
	b=ooQM2S60HTe7M5//K5UKNuhuDZnF9T5MdseFhpoCKysNwVIUdkYj3UEl5ush3Nx4XO4f
	 EXeFA5MdLUbCmCyIRbBvB78dZ9Lm/H0elb5EBBPA/b+V1UB8e3LxED/xt9rSFgkWJOpXz
	 fCtnFINpOGVRGXLWiT+SOXxW8OMn60AML2m2UwMIdDjKWWvWE6p0+urymp01j/MIFn6vv
	 9CTkCmIgGTz8M8I0OAPpPrG8DpgCfiPsHYBZosRLsaSgXcX3Al2i+p5W55knXDlK21XFi
	 a6Dc2JIVNNt0dXYRnShZ/7MeFIoQki/dW9iDdAs2W1p7M/CTGvvFv2LKLKLnGrgxk0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iu9a+aj+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F3B606A327;
	Thu, 10 Dec 2026 13:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iu9a+aj+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30551F00936;
	Thu, 10 Dec 2026 13:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908764;
	bh=dx18Ck7twH9i6AQqNk0recivXh/gbQ/G7oNc2t72/y4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Iu9a+aj+A9wBYS0gH6amS55cH953rRj9yqPgAXHOo/YAtawgpr7gkVw1fLZNcfovJ
	 Z5zo3UnGTAGjU04Y0T1bGWa1RqCNrEwRjJWaJ6OyVU6Jlq1LxwTSbuMXO8nZJ6atGg
	 sesbnPbX6mtohO0xVB7pji8QpcHMrv3ExV6PNRKAIc+fowHZpKaRD94eUSHY5eGUhV
	 8hyQatqQemD/4jKPHZwy0pfXPyKxhW2+cufTaZ5I342422V9CjkDG9ciW4umBUEW11
	 Ev6mN1UVeTTvoPyjdcOY9Wn2F5eHuxznD02foscD0wbagRJ5T/FsWNPC6hxph/6x9d
	 5HBlqR+TkyCXg==
Subject: Re: [PATCH net 2/9] mptcp: reset the subflow on abort after fallback
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 stable@vger.kernel.org
Date: Thu, 10 Dec 2026 13:19:23 +0000
Message-ID: <179690876324.3148.4421568496277969742@kernel.org>
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-2-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-2-60e7d20d3bb6@kernel.org>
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

- [Low] After a fallback, mptcp_do_fastclose() (net/mptcp/protocol.c) now
  sends a TCP RST on a subflow that is still in TCP_SYN_SENT.
- [Low] mptcp_do_fastclose() (net/mptcp/protocol.c:3203) tags every reset
  with SK_RST_REASON_TCP_ABORT_ON_CLOSE and never increments…

--

mptcp: reset the subflow on abort after fallback

This patch removes the fallback early return in mptcp_do_fastclose(), so
subflows of fallback sockets now get a plain TCP reset when the
connection is aborted. It also moves the TCP_CLOSE transition in
__mptcp_close_ssk() ahead of the in-accept-queue check. This avoids a
second reset from inet_child_forget() when a listener is closed.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index c866fcb72ad0f..5493f8ec7f317 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -3182,10 +3183,7 @@ static void mptcp_do_fastclose(struct sock *sk)
>  	mptcp_backlog_purge(sk);
>  	msk->fastclosing = 1;
>  
> -	/* Explicitly send the fastclose reset as need */
> -	if (__mptcp_check_fallback(msk))
> -		return;
> -

[Severity: Low]
Without this early return, the loop below skips only subflows in
TCPF_LISTEN or TCPF_CLOSE:

    /* Some subflow socket states don't allow/need a reset.*/
    if ((1 << ssk->sk_state) & (TCPF_LISTEN | TCPF_CLOSE))
        goto unlock;
    ...
    tcp_send_active_reset(ssk, SK_RST_REASON_TCP_ABORT_ON_CLOSE);

Does this now send a RST on a fallback subflow that is still in
TCP_SYN_SENT?

mptcp_connect() can call mptcp_early_fallback() before the subflow
connect. This happens when MD5SIG is set, when
mptcp_active_should_disable() is true, or when mptcp_token_new_connect()
fails.

A non-blocking connect() that returns EINPROGRESS can then be followed
by close() with SO_LINGER {1, 0}, or by connect(AF_UNSPEC). Both reach
mptcp_do_fastclose() with the ssk in SYN_SENT. No MPTCP option is added
after a fallback, so this is a plain RST|ACK with ack_seq = rcv_nxt = 0.

Before this patch, the ssk reached tcp_disconnect() with
old_state == TCP_SYN_SENT. tcp_need_reset() excludes that state, so no
RST was sent and only ECONNRESET was recorded:

net/ipv4/tcp.c:tcp_disconnect() {
    ...
    } else if (old_state == TCP_SYN_SENT)
        WRITE_ONCE(sk->sk_err, ECONNRESET);
    ...
}

send_fastclose is now set, so __mptcp_close_ssk() moves the ssk to
TCP_CLOSE before tcp_disconnect() runs. That branch is therefore skipped
too.

The commit message says:

    the reset is now sent as without a fallback, also in LAST_ACK or
    CLOSING, while TCP does not send one there once everything has been
    sent.

Should SYN_SENT be skipped here for fallback sockets, as plain TCP does?
If not, could the commit message mention SYN_SENT next to LAST_ACK and
CLOSING?

> +	/* Explicitly send the fastclose reset, a plain one after a fallback */
>  	mptcp_for_each_subflow_safe(msk, subflow, tmp) {
>  		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
>  

[Severity: Low]
Fallback subflows now also get their reset from mptcp_do_fastclose().
That function always uses SK_RST_REASON_TCP_ABORT_ON_CLOSE and never
increments LINUX_MIB_TCPABORTONCLOSE.

include/net/rstreason.h documents this reason as:

    * @SK_RST_REASON_TCP_ABORT_ON_CLOSE: abort on close
    * corresponding to LINUX_MIB_TCPABORTONCLOSE

and __tcp_close() always pairs the two:

    NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPABORTONCLOSE);
    tcp_set_state(sk, TCP_CLOSE);
    tcp_send_active_reset(sk, SK_RST_REASON_TCP_ABORT_ON_CLOSE);

Is it intended that the tcp_send_reset tracepoint reason and the nstat
counters for fallback connections now differ from plain TCP?

Closing a fallback socket with unread data now resets the connection as
tcp_close() would, but TCPAbortOnClose stays at zero.

The SO_LINGER 0, disconnect() and close timeout paths also change for
fallback sockets. Their reset used to come from tcp_disconnect() with
SK_RST_REASON_TCP_STATE, which is what TCP itself uses for linger 0,
together with LINUX_MIB_TCPABORTONDATA. It is now reported as
ABORT_ON_CLOSE.

The orphan OOM path is similar:
__mptcp_close()->mptcp_orphan_oom()->mptcp_do_fastclose(). There, TCP
would use SK_RST_REASON_TCP_ABORT_ON_MEMORY and increment
LINUX_MIB_TCPABORTONMEMORY.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6%40kernel.org
