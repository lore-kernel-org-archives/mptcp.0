Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480937;
	b=I7qAWAK6Udh/5vxUmfvJHlqKWTPv6wxwFdXw5n3Sm3i2xRf1pxWYXNUskTrpuA7gBVLP
	 DafOYoIraNEg7vbzTZITtQ2ZmpjTNunY1MIpP+MGdG4QpfwzPYdvy4bgaRDAp5TRMLz6D
	 MARNFedH+IZB21AY2I7e970qBMY6mOOTifk53Jln64NGVY3bUpQX9o0IWkCGFYMEsHkde
	 TwN7VdKmj//DObmGffsOMqunvjNBCumUqJ7cmpx4dAmJAuvZTa7GHLXB+og1klA/SBaUe
	 hvYrq4joAKmMixoI8FXtKYT442zUIodL+wIOky/ltkFGkTxBw7QwKC49EcehanNkKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480937;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/n9S6QHVvkkeOJpc4o6rITl2iNZzBfCgkoJhrMhRRrY=;
	b=FoJBe1/4Sfn4VEJjFAsenX1O3cgp23u99l58mPwVElcYuAjEYT0ysATWDf/qGshAnO0Z
	 ga+jpoDyiQP+loIjxO9PVVgDkeiqnw4ZetJaj3FQ51jP1ot05ye5gecUF5r+75oxTgth6
	 rPBA4NnyNykuq/sPwmpAd41zOnMsQQ0GlMhCa5xQGIFfF7RGnb38vDXQB38dg9G7Hxwwg
	 SXdITUNYe/iolqVyB1mPvT3Oqq3EyB3edU2qrIFPf0PnFZb2jwFDEGA7Lxr1z8CsaHJoW
	 3pcdepx3PP7HoUhVcROnmaz+H4uuSnRIAY9XhpynfCS7ePXAZYCz2NM/GwDfXgRixNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYAoBnXq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C44606A322;
	Sat,  5 Dec 2026 14:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYAoBnXq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A522F1F0092B;
	Sat,  5 Dec 2026 14:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796480936;
	bh=/n9S6QHVvkkeOJpc4o6rITl2iNZzBfCgkoJhrMhRRrY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jYAoBnXqSKae7NsN+MQRynczT7i7gMfM1mjG3MmmrXTsf79OmzMDIDqVduY55Mvgs
	 rxLvc0TpMSqLdWUIRJ/zcu6LeCQ3ZIkbuJfSIkstG+W393kCzFaGuBzchwAFwG1X3x
	 CC93JZ6yWIo/wMxpoO6mSKyY3y9KfUYf/apba5sqSNsquOZGGogxl4L2wmKL1N1r1j
	 CxOFoIHTVh7gk3iWDItq/+/6sKsIj/tT5JzTEwG9c/WguUJEVQGj4K/+QRRBMlT6ys
	 yotH7GEBQTVLOPBlBqHTj7n+Gfe/FFaNdedSRo+1p2TrGQEr3E//dSZ3/jhTWg68W4
	 ahz24Dv3BmEyA==
Message-ID: <e72a147c-3480-45e0-89e4-3abe23c81d2d@kernel.org>
Date: Sat, 5 Dec 2026 15:28:53 +0100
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
Cc: sashiko-reviews@lists.linux.dev, MPTCP Linux <mptcp@lists.linux.dev>
References: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
 <20261203-mptcp-fixes-for-siocinq-v7-6-e6d589de9cf8@kernel.org>
 <sashiko-outbox-248428@kernel.org>
 <0ac04e420bb265f1f57e8ecf0961a309ace105ff.camel@kernel.org>
 <b178238f-f013-4f9a-83e1-d38c42eb1c98@kernel.org>
 <546e379705e93844278290439f245b94e3190470.camel@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <546e379705e93844278290439f245b94e3190470.camel@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Geliang,

On 05/12/2026 00:06, Geliang Tang wrote:
> Hi Matt,
> 
> On Fri, 2026-12-04 at 13:12 +0100, Matthieu Baerts wrote:
>> Hi Geliang,
>>
>> On 04/12/2026 11:55, Geliang Tang wrote:
>>
>>> Thank you very much for helping me send this v7.
>>
>> You're welcome!
>>
>>> On Thu, 2026-12-03 at 18:50 +0000, sashiko-bot@kernel.org wrote:
>>>> Thank you for your contribution! Sashiko AI review found 3 potential
>>>> issues to consider:
>>>> - [Medium] mptcp: mptcp_inq_hint() omits pending FIN byte on fallback
>>>>   sockets
>>>> - [Medium] mptcp: race in mptcp_inq_hint() counts spurious FIN on
>>>>   fallback RST
>>>> - [Low] mptcp: mptcp_inq_hint() omits TCP_CLOSE check for rcv_data_fin
>>>> --
>>>
>>> I plan to address all three points by replacing the open-coded check in
>>> mptcp_inq_hint() with a new helper:
>>>
>>>         static bool mptcp_pending_eof(const struct sock *sk, u64 *seq)
>>>         {
>>>                 const struct mptcp_sock *msk = mptcp_sk(sk);
>>>
>>>                 if (!mptcp_pending_data_fin(sk, seq))
>>>                         return false;
>>>
>>>                 return !__mptcp_check_fallback(msk) ||
>>>                        (msk->first && sock_flag(msk->first, SOCK_DONE));
>>>         }
>>>
>>> and calling it from mptcp_inq_hint():
>>>
>>>         if (sock_flag(sk, SOCK_DONE) || mptcp_pending_eof(sk, NULL))
>>>                 hint_val += 1;
>>>
>>> Also, the mptcp_rcv_data_fin_in_seq helper can be deleted.
>>
>> Good idea, thank you: the DATA_FIN is then counted in the conditions
>> where mptcp_check_data_fin() will set SOCK_DONE. That fixes the three
>> points, and the series gets shorter!
>>
>> Some small details:
>>
>> - mptcp_pending_data_fin() takes a non-const 'sk': it needs to be
>>   constified, with its 'msk', otherwise the compiler will complain.
>>
>> - The 'seq' parameter can be dropped: it is always NULL, no?
> 
> I'll keep this 'seq' parameter since it will be used in subsequent patches.

OK.

>> - (Optional) The fallback condition duplicates the one from
>>   mptcp_check_data_fin(): a small helper used by both would keep them in
>>   sync? (I didn't check in details)
>>
>> Also, it might be good to add a short note in the commit (under '---')
>> for the 3 notes from Clashiko (or improving the commit message?)
>>
>>> If you think this is okay, I'll send a v8.
>>
>> Yes please, but I think it is always best to wait for Clashiko review
>> before sending a new version:
>>
>> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org
>>
>> Also, if there are no complain about the 2 first patches, I could
>> already apply them. (But if you are ready before I applied then, feel
> 
> There have been no complaints about the first 5 patches for Clashiko. So patches
> 1, 2, 4, and 5 can all be applied if you want.

OK, just did:

New patches for t/upstream-net and t/upstream:
- ab71be681642: mptcp: fix TFO SIOCINQ overflow in mptcp_inq_hint
- Results: 903a6acff8e8..1f6385e4dff8 (export-net)
- Results: e6c75140c403..a621efb40408 (export)

Tests are now in progress:

- export-net:
https://github.com/multipath-tcp/mptcp_net-next/commit/1cc2e638db9260152dda2ce873c12ea355d6ed9d/checks
- export:
https://github.com/multipath-tcp/mptcp_net-next/commit/120a97fb4e42106b4cee8abd799e1950d6ce3d7a/checks

New patches for t/upstream:
- 658f503e4251: mptcp: add missing memory barriers for rcv_data_fin_seq
- 0e7ab0b26630: mptcp: add mptcp_inq() for SIOCINQ
- 522bc659cdd1: mptcp: use SOCK_DONE in mptcp_inq_hint
- Results: a621efb40408..c74d97230c59 (export)

Tests are now in progress:

- export:
https://github.com/multipath-tcp/mptcp_net-next/commit/4cf6479e48d41dc7dbffc5984e0ae2b63960a856/checks
Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

