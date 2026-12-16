Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441290;
	b=O3ezSYmly0WCL0dpI8NlUAxGJTJ2MnOExJGpCoW3QRRbrZC78VGZBOYmYqKsmW5oh179
	 gphuCfagHvIUZgy+IO0+dF2z9vgizwtB1BgHan5zM4zzrjv3/8NlKjqEJo3OKNsbnLruB
	 r46Q46hJdyDDs24Ip5pdoT+x/mj4YpMvxm8/xqDnkr1aOKH0Lm+txupvGFsvim9xB6b3D
	 x1XrXRyIwy6w3mLp/8c18WJIyCAxUYRm8i5PrNXIWUKcSsCXKZTBO9APniSxApBhZb82I
	 7Pm6G5BurpDAusyZOP3pQbTq1hJdiv3f/350ojvA3If5935E2QdGUMp9qv3a77MtJVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441290;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sH301HEiIGpPozfaeejt+vaXcG3Vphu5KE2llErymyY=;
	b=2P8p0gicXl7C4RmkFa1GTskw7ZKOPglM8h4wt/kj6KE4qMdHtztEbnoHauTRhEdvE0fy
	 HyA69oWSub+VCUzC0n/SSlVGwQvnnzyWR48rzAX74n+5JMcOigZVscBrKvsH8PqEcx4ff
	 AET2kV43oyQH/UOE26KJ07ewfm2APp+tMy+k5D3kSkkiHsYLKJqez1yyHQWrtorveFyxT
	 fxSMKaJUK85ziIZA0CJsB1MDqmhNM64MDvOYJaWSvHWjRbo+dW6PaHyvHBGifad2SEHll
	 rulpVM8xgBiY0WJ+WxdGd3lgEu5nhsVRmL00LUBsRVqWcqDMwo+aeaojSAw90RN1niQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCnRTdDl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2154B606A339;
	Wed, 16 Dec 2026 17:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCnRTdDl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 019FA1F00936;
	Wed, 16 Dec 2026 17:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441289;
	bh=sH301HEiIGpPozfaeejt+vaXcG3Vphu5KE2llErymyY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KCnRTdDlFTY4Xxz9E0c1MpmZMrvCkdAL48IznpH4IwzMcAa7SBKuXHLkIz5RuBMGI
	 V4mPXWqsNn8+tAwMZEs95EH5sSp48Pys8SAvfV1BRwImxgKHIPs6lD2z6DcEBU6Uug
	 WQjFThifnLR5BXn5lajYoM66zt5O3v80domEqF5ES959Ne5rbge3b3Jt8QaI5fxoBg
	 bZvgdvIzVHcnEAuw+AlVRA1UoIDFvMQsCaU0DEgwI7sslBI9RmzFiLXFo/wnFf2Nqn
	 7h2NeH6Zsxx/13eAknKpNpx0Zlv1kCu/oY3VEqndVWlA2rQWih9svS7uJfJBGm++xb
	 cxvNlm0oaeUqA==
Subject: Re: [PATCH net 5/9] mptcp: keep room for infinite map after fallback
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, dcaratti@redhat.com, cpaasch@openai.com, fw@strlen.de,
 dmytro@shytyi.net, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 mason@kernel.org, stable@vger.kernel.org
Date: Wed, 16 Dec 2026 17:14:48 +0000
Message-ID: <179744128854.3136.10141536414697888946@kernel.org>
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-5-39063154cdfb@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-5-39063154cdfb@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch reserves room for the infinite-mapping DSS in the
  MSS only while `subflow->send_infinite_map` is set.

--

mptcp: keep room for infinite map after fallback

When an MPTCP socket has fallen back to TCP but the infinite mapping is
still waiting to be sent, the NULL-skb MSS estimate now keeps room for
the DSS option. The aim is that the skb carrying the infinite mapping
fits in the MTU. A comment in mptcp_sendmsg_frag() is also updated.

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index bd9b2b73cad55..4643025c4c13d 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c
> @@ -894,9 +894,11 @@ int mptcp_established_options(struct sock *sk, struct sk_buff *skb,
>  	opts->suboptions = 0;
>  
>  	/* Force later mptcp_write_options(), but do not use any actual
> -	 * option space.
> +	 * option space, except for an infinite mapping still to be sent.
>  	 */
> -	if (unlikely(__mptcp_check_fallback(msk) && !mptcp_check_infinite_map(skb)))
> +	if (unlikely(__mptcp_check_fallback(msk) &&
> +		     !mptcp_check_infinite_map(skb) &&
> +		     (skb || !subflow->send_infinite_map)))
>  		return 0;

[Severity: Medium]
Is the DSS room kept for long enough here? The same mptcp_sendmsg_frag()
call that builds the infinite-map skb also clears send_infinite_map:

net/mptcp/protocol.c:mptcp_update_infinite_map() {
    ...
	mpext->infinite_map = 1;
	mpext->data_len = 0;
    ...
	mptcp_subflow_ctx(ssk)->send_infinite_map = 0;
}

>From then on, every NULL-skb estimate takes the early "return 0" above,
but the skb itself still has mpext->infinite_map set.

tcp_current_mss(), as reached from tcp_push_pending_frames(),
tcp_data_snd_check() and tcp_retransmit_skb(), would then leave out the
DSS. __tcp_transmit_skb() would still write the full DSS (24 to 28
bytes) for that skb.

tcp_established_options() lets SACK use whatever option space MPTCP
leaves. Can the infinite-map segment then grow past the MTU without any
PMTU change? Without timestamps:

- At creation there are no SACK blocks. The MSS is MTU - 40 - 28, so
  skb->len is MTU - 68.
- Later, one SACK block or a D-SACK is pending. tcp_current_mss()
  returns MTU - 40 - 12, which is larger than skb->len. Neither
  tcp_write_xmit() nor tcp_retransmit_skb() splits the skb.
- __tcp_transmit_skb() writes the DSS (28) plus one SACK block (12),
  which is 40 bytes of options. The segment is MTU + 12.

With DF set, would ip_fragment() or ip6_fragment() drop it with
-EMSGSIZE? Each retry would then fail the same way until the SACK or
D-SACK state clears.

With timestamps, only 4 bytes remain after TS + DSS. In that case it
looks like only the AccECN and BPF option paths could still grow the
header.

The commit message says:

  This room is only kept until the skb carrying the infinite mapping is
  created, not until it is acked: an MSS decrease in between, e.g. after
  a PMTU drop, is unlikely right after an MP_FAIL

SACK and D-SACK blocks show up whenever inbound data is lost or
reordered, so this window looks easier to hit than a PMTU drop.

The regular path seems to have the same window, since the fallback
happens in mptcp_update_infinite_map() itself.

Could the DSS room be kept until the infinite-map skb is acked? For
example, it could be kept while an skb with infinite_map set is still
in the write or retransmit queue, instead of being dropped when the skb
is created.

>  
>  	if (unlikely(skb && TCP_SKB_CB(skb)->tcp_flags & TCPHDR_RST)) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb%40kernel.org
