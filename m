Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022609;
	b=yFpFX1g3FLQdgEE9y7XSoZC8Uzr70E1FEb4V4g1FNGQ/jc37DHfY/Ri5sfBGxqnkW2kT
	 IGHWA/VmU/ooDFGymbohPF5kjwFl1xV8UjR4yUdOVhnxZdsHR7QrhYwuyTuI8sz2/t/+o
	 ZWlQdWXRSksYD521pWb/O0aPocAV+flwqcdCQQO5FpXP0eT40W15mfquGj7bxGBjyCuuk
	 Uq5wom0CC4fnur+Gt338oNNQgei3QxAMLhjQZQz+VujDFFpY1nGjwSnD3LeFmBreGAcvo
	 ysZKvP6S41D69Tjn4KRX8RxUlqfS0n5/oTNgvfEGM83uSidSqTTDSB+uKCs1iBOqHEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022609;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7dm1hYqg1r2nkeYSIwynh6+He4206QxYXUaMtWlD8so=;
	b=N0zsG9Dv5E6Hi5Zdd4ejqlmJNENsm2zp3CpapsudrdE7VKg2pTYdjOLgQdSji6VDyi2H
	 wEOIei/f605xXaNNFP1t+ebbUefqsHoGRPWJB0RB1gphbXNCm3w0+8zVnm8CGgygRHF4A
	 TrC4OZ5eDJNWiJCFsUS6CnTXf1Px3Qucc3Jhnas7YI6NSb1wjrIRQX0p/KHyFDeF/Isb/
	 b4nwzbZ/XqfwlURsrCXqn5KACsgnDt4DvZIHm+2zst+ultbaXRA1M/k6WBM2g5EHLEMUw
	 ZXu8MV30Abz7p8ICxdNZBaaQLze9y/LBog5lo/1rBTRr0+e6QCcD+7N62mr34VZPWhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/qCiA74";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC15B606A325
	for <mptcp@lists.linux.dev>; Fri, 11 Dec 2026 20:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/qCiA74
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BC911F0156A;
	Fri, 11 Dec 2026 20:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022609;
	bh=7dm1hYqg1r2nkeYSIwynh6+He4206QxYXUaMtWlD8so=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K/qCiA74CUYD+gn+GThbGRJnktiEJgdW3K3qjuOa7i/Lpq5F/WQNwF1JKSMEn3iat
	 aHzGCVmgecy/bzQwRTABLHOF5DG8ihx7Av5WMJf+sD0vMgSlWlR/J1oYjrAaHE3WMG
	 +HjzepixxDTpQiWolRDu4hDitkhCVaW3lpVmHo6hZUw5KWoRLtyaDqZ47J3BXGy57B
	 HzWuc3CRdebyWtcog8KejUatXg4pSUifneTFnEaLDtosY+TE965wkC2fMyfHQGZXUw
	 XZAPQgroqwf9HJFYaaRwQvFycCM+Ts41lMqcBWim48dKPOPooIN1u+GcM18rO3Xnma
	 NyggCBtcTeQjA==
Subject:
 Re: [PATCH mptcp-next v16 05/12] mptcp: handle SO_ZEROCOPY in setsockopt
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 11 Dec 2026 20:56:48 +0000
Message-ID: <179702260875.3145.16969185431468131679@kernel.org>
In-Reply-To: <2fa3d9607db475cfaf2dd787abc6fe0f07c9f278.1796884991.git.tanggeliang@kylinos.cn>
References: <2fa3d9607db475cfaf2dd787abc6fe0f07c9f278.1796884991.git.tanggeliang@kylinos.cn>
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

- [Low] The data-race annotation of setsockopt_seq is only partly done
  and does not match what the patch implies.

--

mptcp: handle SO_ZEROCOPY in setsockopt

This patch exposes SO_ZEROCOPY through the MPTCP SOL_SOCKET setsockopt
dispatcher. It sets or clears SOCK_ZEROCOPY on the msk, propagates it to
all subflows, and syncs it in sync_socket_options(). It also wraps the
setsockopt_seq write in the new helper with WRITE_ONCE(), and the
lockless read in subflow_syn_recv_sock() with READ_ONCE().

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 85695fe00cc38..26f90ad51c0ea 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -963,7 +963,7 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
>  		}
>  
>  		/* ssk inherits options of listener sk */
> -		ctx->setsockopt_seq = listener->setsockopt_seq;
> +		ctx->setsockopt_seq = READ_ONCE(listener->setsockopt_seq);

[Severity: Low]
Is the setsockopt_seq annotation complete here?

This READ_ONCE() pairs with the WRITE_ONCE() in the new
mptcp_setsockopt_sol_socket_zerocopy() in net/mptcp/sockopt.c. The other
stores to the same field are still plain:

mptcp_sol_socket_sync_intval()
mptcp_setsockopt_sol_socket_linger()
mptcp_setsockopt_sol_tcp_congestion()
    subflow->setsockopt_seq = msk->setsockopt_seq;

In mptcp_sockopt_sync_locked() the read is already annotated, but the
store right after it is not:

    if (READ_ONCE(subflow->setsockopt_seq) != msk->setsockopt_seq) {
        sync_socket_options(msk, ssk);

        subflow->setsockopt_seq = msk->setsockopt_seq;
    }

On a listening msk, conn_list holds the listener subflow. So
setsockopt(SO_KEEPALIVE, SO_MARK, SO_DEBUG, SO_LINGER, TCP_CONGESTION,
and so on) still writes listener->setsockopt_seq with plain stores from
process context. Meanwhile subflow_syn_recv_sock() reads it from softirq
without holding the ssk or msk lock.

The same softirq path also reads the listener msk seq with a plain load
in mptcp_sk_clone_init():

    msk->setsockopt_seq = mptcp_sk(sk)->setsockopt_seq;

That load races with the plain store in sockopt_seq_inc(), which the new
zerocopy helper also calls:

    msk->setsockopt_seq = sockopt_seq_reset((struct sock *)msk) + seq;

The underlying race predates this patch. The worst effect looks like one
missed or extra resync in mptcp_sockopt_sync_locked(). This patch only
annotates one reader and one writer, which leaves the annotations
inconsistent.

Would it be better to drop the READ_ONCE()/WRITE_ONCE() changes from this
SO_ZEROCOPY patch? A separate patch could then convert every
setsockopt_seq writer, including sockopt_seq_inc(), and add READ_ONCE()
to the read in mptcp_sk_clone_init().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796884991.git.tanggeliang%40kylinos.cn
