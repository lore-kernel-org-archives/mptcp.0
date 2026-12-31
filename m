Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712176;
	b=ei1Jv5P1mInHU/+M5bXEoQGLnMbPS5qh4OCZ7xk8nvQNMYdq1cln0sVfKLXPv8/BvldC
	 HaFoC7fgl3rBjGXBdrqM3dX0dWPpuldS94WKKI/hpXLf7O7ql0889maQsrqz0EdiiRjFB
	 aPpmpoHFXjcjjt9htCAYshCj4TesNdxQGh5833l+JQgd3bbZtAGll4U0lzx2KsgdT1VoR
	 fO4MCGatrCR0Rsp1KBStfdq0+duMVhp2veGg2jWRurPIp1GtYxbiUBOQSTUMTJeE0gnFx
	 rNVUpvIaB9/N2YeP8IZ68in2W3BbcTYR8b9XFavFSEoqz0p0WX19rxenzfJ5X1nN1vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712176;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+fZHYwGBs03oq/dHQgSaEV0JXNRzNaJwX74dB+TI79k=;
	b=0iV6ZJ4vA1QxppR8DDYF6veG9efbHjfZVFnitDbdzhdzOKNhm6tURblIzHw7IrWeGFql
	 0Gi5vkYc7Ci/Hbvf3oMaq19orp8W7pFyDNfyDZPLj2TEyXhhApK82SazLPNFKOYBFljGK
	 OhvKSoYUJPangRWxy+3GOXU4rEfDBaXLaLb+5qOTgqQ00Fkflg6cwW0utzxADbWBkW0j0
	 SBfqFa57wHjM4WplDkG/kdP5nmYURkAnrsFg4NLgnQJYkDHszBjgbVn+/cxS/IY/Oqjy6
	 9h9ONfNob1JZFzNATgSdH1KNKlv+RuStmAqfWMcSjv0ePXJYixIynwFtmsRD8aWnfdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mkq+TZpQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D6B606A31F;
	Thu, 31 Dec 2026 10:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mkq+TZpQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93A7E1F000DD;
	Thu, 31 Dec 2026 10:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712176;
	bh=+fZHYwGBs03oq/dHQgSaEV0JXNRzNaJwX74dB+TI79k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Mkq+TZpQyYe8peIFVL6QBtgsbUrkXE4my8M5+8+sLugc28X8detqqWtQaapIsdowC
	 pwbC1HQqEXHZJsbSvhkFmM154jTt4VLsdHwpN+rIz0H5+Lh+PZV5ArdLnl86moMdCz
	 G+464cNuq8NqjxywiEjAzSGSeIEEOEm6wdH1IeP6BBFsuYmzGPc73R0WIJrTUaNjWo
	 nRtxA98zyfM2arKEn9VVPCoJmH1NH9ipSzh0J6w99ifsSfvpHkzLjN0cCIrXvJkCI1
	 o5VIsFcGovWE50U+hh1SQV40WhSpDTsoRH3/78Ju2ImCVfK1DVrWOnhd/Mu4+gBZH+
	 zz7/nTGdD1M9g==
Message-ID: <dcfde8e5-810a-4198-8e43-0e6fb09cdaf9@kernel.org>
Date: Thu, 31 Dec 2026 11:16:11 +0100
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
Subject: Re: [PATCH net 11/11] mptcp: pm: tolerate extra_subflows reset on
 disconnect
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, cuitao@kylinos.cn, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-11-ab56669a26ee@kernel.org>
 <179867515738.2435140.12738424440338208094@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179867515738.2435140.12738424440338208094@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 31/12/2026 00:59, netdev-bot+sashiko@kernel.org wrote:

(...)

>> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
>> index fab16d953dbfe..55e431b051a17 100644
>> --- a/net/mptcp/pm_userspace.c
>> +++ b/net/mptcp/pm_userspace.c
>> @@ -426,11 +426,12 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>>  	local.flags = entry.flags;
>>  	local.ifindex = entry.ifindex;
>>  
>> +	lock_sock(sk);
>> +
> 
> [Severity: Medium]
> This is a pre-existing issue, but can this command act on a different
> connection from the one identified by the requested token?

(...)

> The patch notes mention a follow-up for net-next, "mptcp: pm: userspace: no
> cmd after a disconnect". Is it expected to cover the case where the PM type
> changed too?

Yep... it checks the token again with the socket lock held, and the PM
type can only change when disconnecting, after the release of this token.

> [Severity: Medium]
> This isn't a bug introduced by this patch, but can this increment in
> mptcp_pm_nl_subflow_create_doit() wrap the u8 extra_subflows counter?

(...)

> The patch notes mention that "mptcp: pm: userspace: cap extra_subflows on
> Netlink subflow creation" will be sent to -net later. Would it make sense to
> have it in the same series as this patch?

This is not new, and this series reached the limit (with the previous 4
I sent for TCP ULP): this other patch will be sent later on.

(...)

> [Severity: Medium]
> This is a pre-existing issue, but does the error path right after this
> release_sock() remove a local address entry that the request did not create?

(...)

> The patch notes mention a follow-up for net-next, "mptcp: pm: userspace: keep
> known addr on connect error". Will it also cover the cleanup being done
> outside the socket lock?

No, but the one from your previous comment does: the cleanup is then
done with the lock held.

>> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
>> index d2af8dd0b723d..40158d14f8c94 100644
>> --- a/net/mptcp/protocol.h
>> +++ b/net/mptcp/protocol.h
>> @@ -1298,8 +1298,14 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
>>  /* called under PM lock */
>>  static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
>>  {
>> -	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
>> -	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
>> +	if (unlikely(msk->pm.extra_subflows == 0)) {
>> +		/* the counters might have been reset by a disconnect */
>> +		if (inet_sk_state_load((struct sock *)msk) != TCP_CLOSE)
>> +			pr_warn_ratelimited("extra_subflows underflow, msk=%p\n",
>> +					    msk);
> 
> [Severity: Low]
> Is the TCP_CLOSE test in __mptcp_pm_close_subflow() enough if the msk has
> already started a new connect() when the MP_JOIN is refused?

(....)

> The commit message says the message is kept "to leave a trace of any imbalance
> we would still not know about". The patch notes mention that the counter can
> be wrong by one after a disconnect and a reconnection, but not that this
> known case can also print the message.
> 
> Could the commit message or the comment above mention it?

Not worth a new version: it is only theoretical, and would only cause an
extra message.

>> +		return;
>> +	}
>> +	if (--msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
> 
> [Severity: Medium]
> This isn't a bug introduced by this patch, but can the zero check and this
> decrement in __mptcp_pm_close_subflow() race with the reset done by
> mptcp_disconnect()?

(...)

> The patch notes say that "mptcp: pm: take pm->lock in mptcp_pm_data_reset()"
> will be sent to net-next later, and that the counter can still be wrong by
> one. Since the error can be larger than one here, would it be worth having
> that change together with this fix?

No: this is not new, and only theoretical as well. This other patch has
a Fixes tag, so it can be backported too.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

