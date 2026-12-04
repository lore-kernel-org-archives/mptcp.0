Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386351;
	b=e8cXtq8dWiB5ZPRsJrfxWX96cnhHM9TPqPwYnL/N4E803VYCuLH8NoqOVdPq4sAPbmgW
	 k/Tzkui0fOp7h0f6NR4YsMinNXEhtRKpMupeXHpklO4f8YPgh3cziFRXz+TVkDvSdJIqG
	 5HfTCWwEohDRN+GIbLnLIZS/Dxv6LbcsCN+qbcE89u4QSPI4SV8FFbPBcxN/BpYbcHHaw
	 /iWz1goxeGWEJyeAXjqCHCnHBpRVWl0kuiNz46CHoSKC3bGM/Reow7s5/BRH3CcVHa9zR
	 Va3ZRC60299FEPPz6WEzPcJOBEJz+yYRt/FfdGp6c57mzLFhJJ4+A7A71BzmxOz6Etw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386351;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=U4VoCrOulLLgpn7Hrnv7A5mEL39kucu0pVTlgkPkkoo=;
	b=Ilw+rgWh2VDu1Dy45oYhO1AKnxzg5OMr6PwasE9cEaeBvvrZp74A3e4fl4H/v8JRSVf3
	 LNKmnZCEC56rcsFFdgy5I6pwog04jaigrr2w70KE9lK+Fu6sD6ClrFeEGDCBpSndYyVNB
	 PBAZHMaIgLSUUIGfEPsrSjzCDLRKMyLxdtRsNMeFNgtApmd5LsmnmuF6JtXdDJMerMzkU
	 J0uTvnputRR7xhwAC1JI1G87UiO+nv5aKU13hy4hs/yvFNqlU8fsi6MpSBUnDSGwLI2qm
	 aQTM6L28QkfOQw5souj9tYH4M++M81+eCc2/vKYkHmoKSWjJjb3MR89CoUm+odG+npA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWM3b3d2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21F2606A32F;
	Fri,  4 Dec 2026 12:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWM3b3d2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5301F000C2;
	Fri,  4 Dec 2026 12:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796386350;
	bh=U4VoCrOulLLgpn7Hrnv7A5mEL39kucu0pVTlgkPkkoo=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=hWM3b3d26bC8ircxkZTo9yCDXuHwYah59I3RDhgS1W8btInclCQpx0AojNQSTFdbe
	 A15fa+auikVe6/YkPgPGGBgOc6LK1L0LzVdGseuZJTfdZx2xA37cPTkwH/WSDiB2dd
	 yjYZsWJCOLWo6AbEisBWUV71yClr3Pd1og3OeVfyCepWobWjK3aeWh1jgG+r5QuIgg
	 0fsfUI23nqymqw6jDv9ryOxXqyGiW0zQGCm2+Qad3LrbMiV69cpfMjPLJcakUYw9xX
	 iDnkrQw7X4xmZAEC2qyzk8Gba7uCIwiHnn8ukSxgQv4bIqDNuhU0TIR6Wt8mFwF9Lj
	 Nd4eYfQG4omHQ==
Message-ID: <b178238f-f013-4f9a-83e1-d38c42eb1c98@kernel.org>
Date: Fri, 4 Dec 2026 13:12:27 +0100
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
Subject: Re: [PATCH mptcp-next mptcp-net v7 6/6] mptcp: count the DATA_FIN in
 mptcp_inq_hint
Content-Language: fr
To: Geliang Tang <geliang@kernel.org>
References: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
 <20261203-mptcp-fixes-for-siocinq-v7-6-e6d589de9cf8@kernel.org>
 <sashiko-outbox-248428@kernel.org>
 <0ac04e420bb265f1f57e8ecf0961a309ace105ff.camel@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, MPTCP Linux <mptcp@lists.linux.dev>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <0ac04e420bb265f1f57e8ecf0961a309ace105ff.camel@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Geliang,

On 04/12/2026 11:55, Geliang Tang wrote:

> Thank you very much for helping me send this v7.

You're welcome!

> On Thu, 2026-12-03 at 18:50 +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 3 potential
>> issues to consider:
>> - [Medium] mptcp: mptcp_inq_hint() omits pending FIN byte on fallback
>>   sockets
>> - [Medium] mptcp: race in mptcp_inq_hint() counts spurious FIN on
>>   fallback RST
>> - [Low] mptcp: mptcp_inq_hint() omits TCP_CLOSE check for rcv_data_fin
>> --
> 
> I plan to address all three points by replacing the open-coded check in
> mptcp_inq_hint() with a new helper:
> 
>         static bool mptcp_pending_eof(const struct sock *sk, u64 *seq)
>         {
>                 const struct mptcp_sock *msk = mptcp_sk(sk);
> 
>                 if (!mptcp_pending_data_fin(sk, seq))
>                         return false;
> 
>                 return !__mptcp_check_fallback(msk) ||
>                        (msk->first && sock_flag(msk->first, SOCK_DONE));
>         }
> 
> and calling it from mptcp_inq_hint():
> 
>         if (sock_flag(sk, SOCK_DONE) || mptcp_pending_eof(sk, NULL))
>                 hint_val += 1;
> 
> Also, the mptcp_rcv_data_fin_in_seq helper can be deleted.

Good idea, thank you: the DATA_FIN is then counted in the conditions
where mptcp_check_data_fin() will set SOCK_DONE. That fixes the three
points, and the series gets shorter!

Some small details:

- mptcp_pending_data_fin() takes a non-const 'sk': it needs to be
  constified, with its 'msk', otherwise the compiler will complain.

- The 'seq' parameter can be dropped: it is always NULL, no?

- (Optional) The fallback condition duplicates the one from
  mptcp_check_data_fin(): a small helper used by both would keep them in
  sync? (I didn't check in details)

Also, it might be good to add a short note in the commit (under '---')
for the 3 notes from Clashiko (or improving the commit message?)

> If you think this is okay, I'll send a v8.

Yes please, but I think it is always best to wait for Clashiko review
before sending a new version:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org

Also, if there are no complain about the 2 first patches, I could
already apply them. (But if you are ready before I applied then, feel
free to send them in a v8)

One last point, if you want to easily take over, you can launch these
commands:

  $ git switch t/upstream && git pull     # or export or for-review
  $ b4 prep -n mptcp-fixes-for-SIOCINQ \
       -F 20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

