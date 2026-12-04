Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382316;
	b=yn/H2CTIEeKmGu9uo3tQ2398IkY3G0cSSoCvbc10GoKnOkfgDkSUXQQplxd9jUW9+oGc
	 PhrhPlCdcrLA7iK404wvSr/cwRxib1/r+BVmYfxCrPA34G/qGwBU7WVSzZFZJcHS1ib4h
	 YOpcNbMDlsALSt1+dB0LAXOP6ijcbfHSxxNM1dOX3ZcebtEQpkAaKcevUftQAgaHsHhCf
	 WIoS0DEjhqMHu60R7KvLUE28xNgAuWMv+etLi1TrbXUJgi8QPP9jqgDuA+g06x+/SpsCu
	 jrOOuHPYREI3OJPeduioMMVEjufOTWRhJI2ZBTzBYxmRWjpZAon9fjXU+jsZDYR7NWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382316;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=S8qwLx7mxLMxpnl+QeHH6RxIja/ntT+uIRgZ9opjQx0=;
	b=bhfh4c2GidXn0hL32DngI7uWXLdsvdKBR4pJsWtcIFrVtJCwTq8qqTcu74q6nmtPwapq
	 xnWNe13hyGlJ4YeC7zDVS8L3jYs7kxK8FmTsxDawUaAoYHTR2tRAtPFCzBnNIUVEOu36+
	 JBkxCsjC9/F+R7AlOGygMguj0hqEWGBkQGnXEMXuPkAGUPh/As+DAQ3jJ/YkjdMOCv3LU
	 eaDHbpNhpC2hjNADP6taVjsluNgWLvlWlOygVEk4SKYgQZnahdAQCtT0yXP7F7L3r4UXI
	 FVhuOagDevm1NL2tyrq3UEcMuZeuQJ8y8jq3SrawFOz+Ys4rP11ZsVCUZz7yT2Bq32A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjlPKf5F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA72606A333;
	Fri,  4 Dec 2026 11:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjlPKf5F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6551F0092C;
	Fri,  4 Dec 2026 11:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382315;
	bh=S8qwLx7mxLMxpnl+QeHH6RxIja/ntT+uIRgZ9opjQx0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FjlPKf5FJcs3+h7wG71DhGvbLJk4LPfoyay68FoMa50w4954hMBXhgEYmGgaAB7ex
	 lOwAu86cVqHWVtjzla83Gm4Y53GT1fJ+jNXmJox9vbnwQAw2DTGRUMWrzJLADvECvi
	 2Rc3l+UlgmPeearuWVWpnxs1wwxMaxF9GgVPH753148UbG8me4JY2BcbOyHngVT3QR
	 7OIWqf1UkkcbjoFe1VJ1h6ZtZFSdKFwyu9H2RDD/iRn+CoPS4/fIrmha2rkM78lWz7
	 fN+dR91sg1JqBDmnyAWkiPdoprspzuoSM7dmh/jwbo8Ws222K8q7INs1flMSIqun1e
	 vSxuDzreZ4NFA==
Message-ID: <d021e6e0-1c96-40f0-8aca-e6096761eb85@kernel.org>
Date: Fri, 4 Dec 2026 12:05:09 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net] mptcp: pm: preserve the port when removing ID 0
Content-Language: fr
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Kalpan Jani
 <kalpan.jani@mpiricsoftware.com>, netdev@vger.kernel.org,
 mptcp@lists.linux.dev
References: <179633974213.577499.3953204420789445318@skku.edu>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179633974213.577499.3953204420789445318@skku.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Kyuwon,

Thank you for sharing this patch.

On 04/12/2026 06:11, Kyuwon Cho wrote:
> The ID 0 removal path copies the MPTCP socket's local address, then clears
> its port before looking for a pending ADD_ADDR.  An ID 0 ADD_ADDR that was
> announced with a port is stored with that port

I think the root cause of your issue is there: an ID 0 ADD_ADDR
shouldn't be announced with a port: the ID0 is a bit special: it is
linked to the initial subflow IP address and port. It should then use
the "default" port (set to 0 then), the one linked to the msk, so the
initial one.

> so removal misses the
> entry.  A later announcement of the same address finds the stale entry and
> warns:
> 
>   WARNING: net/mptcp/pm.c:451 at mptcp_pm_announced_alloc
>   RIP: 0010:mptcp_pm_announced_alloc (net/mptcp/pm.c:451)
>   Call Trace:
>    mptcp_pm_create_subflow_or_signal_addr (net/mptcp/pm_kernel.c:377)
>    mptcp_pm_nl_add_addr_doit
>      (net/mptcp/pm_kernel.c:983 net/mptcp/pm_kernel.c:1049)
>    genl_family_rcv_msg_doit (net/netlink/genetlink.c:1114)
> 
> Use the port supplied with the removal request.  Portless removals continue
> to use zero, while port-specific entries can now be found and removed.
> 
> Fixes: 2ac7d6e62076 ("mptcp: pm: kernel: drop pending ADD_ADDR when removing ID0")
I started working on a fix when this patch was sent upstream. I was
doing that:

================================= 8< =================================
diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index d3014bf57bf3..cd9df9f56d96 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -314,6 +314,7 @@ static void mptcp_mpc_endpoint_setup(struct mptcp_sock *msk)
 	pernet = pm_nl_get_pernet_from_msk(msk);
 
 	mptcp_local_address((struct sock_common *)msk->first, &mpc_addr);
+	mpc_addr.port = 0; /* entries for ID0 don't have a specific port */
 	rcu_read_lock();
 	entry = __lookup_addr(pernet, &mpc_addr);
 	if (entry) {
@@ -368,7 +369,7 @@ static void mptcp_pm_create_subflow_or_signal_addr(struct mptcp_sock *msk)
 
 		/* Special case for ID0: set the correct ID */
 		endp_id = local.addr.id;
-		if (endp_id == msk->mpc_endpoint_id)
+		if (endp_id == msk->mpc_endpoint_id && local.addr.port == 0)
 			local.addr.id = 0;
 
 		/* If the alloc fails, we are on memory pressure, not worth
@@ -409,7 +410,7 @@ static void mptcp_pm_create_subflow_or_signal_addr(struct mptcp_sock *msk)
 		__clear_bit(local.addr.id, msk->pm.id_avail_bitmap);
 
 		/* Special case for ID0: set the correct ID */
-		if (local.addr.id == msk->mpc_endpoint_id)
+		if (local.addr.id == msk->mpc_endpoint_id && !local.addr.port)
 			local.addr.id = 0;
 		else /* local_addr_used is not decr for ID 0 */
 			msk->pm.local_addr_used++;
@@ -975,6 +976,7 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 
 		/* if the endp linked to the init sf is re-added with a != ID */
 		mptcp_local_address((struct sock_common *)msk, &mpc_addr);
+		mpc_addr.port = 0; /* entries for ID0 don't have a port */
 
 		lock_sock(sk);
 		spin_lock_bh(&msk->pm.lock);
================================= 8< =================================

Could that help for your case? (Note: not tested, it might break
selftests / packetdrill tests: you might want to validate the whole
test suite with: https://github.com/multipath-tcp/mptcp-upstream-virtme-docker)

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

