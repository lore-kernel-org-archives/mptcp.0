Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908767;
	b=sGpzIXnCdRC0Mryk1vSKB+nfEZmfo+AqXcggPsXgLlk6Ffym/qAeqrbkvluDQv3rihWJ
	 YUQZycX3hi/xn/tKW+RfUMVh8Zf4rGXlLMqp5NVndrcJAwWkP9pLm1nzMQbgeQqjSks3o
	 xFrBmqgH2ykCWBuKQ5vvXR3SdTm2nchX5kbafItJ4KjEM7goiRje/elafzhuuErSfUeqA
	 zU/yx3KbKJXILkXgSdm7pPbsS3vHPYS97dJj3qbkamHetJtqGVXbFKF0lfP0WoU3aR1HB
	 wg94b/Zis8cQq5CQIHtDpC8lTr8RPFWhCmsAfO19DJTvNE1Jxu5Rm2b5Cw5qqvFoTZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908767;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cE9RYGxgTh2Wi1F5oxN0uAef7UKeNLXWA2AfDYT24dQ=;
	b=Mz18rIkX837UPdTUbkjPfN0ZwkFtG6l3XuX/rBgbfgj/FWAMMElqx0UFpIO2yL1PlSHX
	 WdZNyvMH7Cy+1TtrHmb7OFxnoAZa4jzAqXmzRc/4L3mSkc1CLuf6cxNSm1dcfcXT8IvK/
	 xCAd+JzKT/5jki6OOioXUw9GEvHzY0Kzi+IIw8tEeAmiIC1n0iflP1qKM0S2yEjvNmSXI
	 W2Juxs6+wsROw1mnUmm4Y1byB6y2ypni3Tu//GGqLeCOwXpP236oxTGK2JrWRrS37IUwm
	 y6vSe05AOkiBPq3cZ1Hburi6BZhk1EMDMLIwUjKx5dOCW9RfW6a7qHf7Z2pJfz3PTpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6SjmeGH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CDE606A331;
	Thu, 10 Dec 2026 13:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6SjmeGH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 388B21F00936;
	Thu, 10 Dec 2026 13:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908766;
	bh=cE9RYGxgTh2Wi1F5oxN0uAef7UKeNLXWA2AfDYT24dQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S6SjmeGHhu+ZAdOk/vi65VpmriG/22gyTeJgtavtd2S3Xsm9TeHxruP3DLEZhP8NQ
	 Ppai2fCdjUspMp3T5jz93V9kx2vOf3lbRAgEkp8c8vVANgHCe41gxQiQ/pTON2ARdi
	 7ZAuq0+PZDUF6UzbH4MKXq59JUSD5xGEM2kN6xjEJshGkV33VSoV0jOHXU9LckZyMo
	 0OZL9bCjwVB0LbZE6etA06RofXCqwgTAyOi6yvofYxsudgyrxVQzNmE19o9PN1IBTv
	 w6YppJSoQ7KtqH77rh2eLZEYMvr5QNfK5VvwGS2JIIVIYxzLwNumW9Rd8IgFqGSS4H
	 t+hKTN9qzDRdw==
Subject:
 Re: [PATCH net 4/9] mptcp: drop non-MP_JOIN cookie ACKs on PM listeners
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 stable@vger.kernel.org
Date: Thu, 10 Dec 2026 13:19:25 +0000
Message-ID: <179690876577.3148.13099671154248087978@kernel.org>
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-4-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-4-60e7d20d3bb6@kernel.org>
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

- [Low] The new rejection branch in mptcp_subflow_init_cookie_req()
  (net/mptcp/subflow.c:319-321) calls subflow_reset_req_endp().

--

mptcp: drop non-MP_JOIN cookie ACKs on PM listeners

This patch makes mptcp_subflow_init_cookie_req() refuse SYN-cookie ACKs
that carry no MP_JOIN option when the listener is a PM listener, so the
request sock is freed and the ACK is dropped. Before this, such ACKs
created children that stayed on the accept queue of a port-based signal
endpoint listener. That could block later MP_JOIN subflows and pin the
netns.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 3c2aff5635759..7e0534d91f0e4 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -315,6 +315,11 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
>  
>  	opt_mp_capable = !!(mp_opt.suboptions & OPTION_MPTCP_MPC_ACK);
>  	opt_mp_join = !!(mp_opt.suboptions & OPTION_MPTCP_MPJ_ACK);
> +
> +	/* PM listeners only take MP_JOIN, like in subflow_check_req() */
> +	if (unlikely(listener->pm_listener) && !opt_mp_join)
> +		return subflow_reset_req_endp(req, skb);

[Severity: Low]
This isn't a bug, but is subflow_reset_req_endp() the right helper for the
cookie path?

Besides bumping the MIB, it attaches an MP_RST reason to the skb:

net/mptcp/subflow.c:subflow_reset_req_endp() {
	SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPCAPABLEENDPATTEMPT);
	subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
	return -EPERM;
}

subflow_add_reset_reason() calls skb_ext_add(skb, SKB_EXT_MPTCP). On the
SYN-cookie ACK path, though, no RST is sent. The -EPERM makes
cookie_tcp_reqsk_alloc() free the req and return NULL:

net/ipv4/syncookies.c:cookie_tcp_reqsk_alloc() {
    ...
	if (cookie_tcp_reqsk_init(sk, skb, req)) {
		reqsk_free(req);
		return NULL;
	}
    ...
}

Then cookie_v4_check() (and cookie_v6_check()) drop the skb silently:

	if (!req) {
		SKB_DR_SET(reason, NO_SOCKET);
		goto out_drop;
	}

The BPF cookie path doesn't reach this code either, because it rejects
MPTCP listeners before it calls cookie_tcp_reqsk_init().

mptcp_get_rst_reason() is only called from the RST-sending paths in
subflow_v4_route_req(), subflow_v6_route_req() and subflow_syn_recv_sock(),
so the EPROHIBIT reason is never read. Each rejected ACK still pays for a
GFP_ATOMIC skb extension allocation, which is freed right away when the
skb is dropped.

Would it be simpler to bump MPTCP_MIB_MPCAPABLEENDPATTEMPT and return
-EPERM directly here? That would match the silent drop on the cookie path.

> +
>  	if (opt_mp_capable && listener->request_mptcp) {
>  		if (mp_opt.sndr_key == 0)
>  			return -EINVAL;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6%40kernel.org
