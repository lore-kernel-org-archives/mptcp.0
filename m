Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425605;
	b=gq2WKUiXaqIoOVnK+ebUOd9phP/6vGugzN+Dqmkr/IlYqW3qbGC7mtCPAqegQPtbif/B
	 bq+aOf+R1lKY5vcltp8fBLhgU8GBn/u+3R5jQXbMnmLdrTKzXFAQZNe8V/rfWgDR0I+sL
	 drO6DdsZQZ2EnlTM/BWshpiScQS0UNgx269lP893yR28Ms98ewR5diZ2aneir79y26evN
	 5lputVpr79CsRRRyISXzxjpnbIMARl68FWkZhBcbxJovClOPtk2kUL6zHAJf3IOHV9oJS
	 EhPymcPF7AmhrbKc/1xgHpyfRdg5qIcn2tnbcH3YTRPCqxpeGS3XxvcT5X2H1kFqkaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425605;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:User-Agent:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tJ1hvXtDylsvGbPuoEEY2Seq73FNWGyDYPWXTngMcXs=;
	b=mVOPEIWrgUO5AUaI0xYF9mgXIsFEpYYz43iw+SPfl1+DJYTCrCx9x7fb632LTbo78mR9
	 V2RmuJkQ6RV/lwAV2mWHkBOX1RpQFG/95JTJ9x+BgCMAUEC/buXCqcCmVEyBibis2sziw
	 cX3QTKssef3vwDIYyeT4cR/tyGToGMkiK/COZiClOPE2JXhYs9OZXw8rkz1FaNNCQ7liW
	 HOnU0z2AyJdlo68Q3VtmYwYCc8XZB0GEZnS2rP9t2ABEvh4DrYJJ/vTx71hhQDtcriaD/
	 MF9u6zkJMy2LI6cnns+TquoRa6TeH8C3joFvpIXyX9EDvLeNTpLUZU7px/ryzaPJjQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbUnNV0U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FB5606A322;
	Fri,  4 Dec 2026 23:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbUnNV0U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F06F1F00936;
	Fri,  4 Dec 2026 23:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796425604;
	bh=tJ1hvXtDylsvGbPuoEEY2Seq73FNWGyDYPWXTngMcXs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XbUnNV0Ujchq8jqE34ZkEavZcmxcethUevXRF4iB2yKo+nYmPIKeAWYMZ5VSQOp88
	 KME2apv3Y68napbC6WJpaxMfhpoBoYe/ms6KGTvpSDaQcXmE6DJpj5XdkGHJj6LmnV
	 s1+FMNjGMaJNeWd+nTlwRrT+cJ1Ble8eNFcA4o1C1XmPJu7X3ZBMCd9ERrfh9iitVB
	 JWUY9z3JOvosHtiyE0hC9pc//+ze0cGQxvgSRo+iJsVGN5PE9ZmLUgIp1g0uRLAGRE
	 29VSSeM4o5x3tebauZ6qdAF9cLk8Zoqh5iCyngRrpX368XRV2OfXIey8sQkXNCsCLg
	 dlgNNG4X4z9tQ==
Message-ID: <546e379705e93844278290439f245b94e3190470.camel@kernel.org>
Subject: Re: [PATCH mptcp-next mptcp-net v7 6/6] mptcp: count the DATA_FIN
 in mptcp_inq_hint
From: Geliang Tang <geliang@kernel.org>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, MPTCP Linux <mptcp@lists.linux.dev>
Date: Sat, 05 Dec 2026 07:06:42 +0800
In-Reply-To: <b178238f-f013-4f9a-83e1-d38c42eb1c98@kernel.org>
References: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
	 <20261203-mptcp-fixes-for-siocinq-v7-6-e6d589de9cf8@kernel.org>
	 <sashiko-outbox-248428@kernel.org>
	 <0ac04e420bb265f1f57e8ecf0961a309ace105ff.camel@kernel.org>
	 <b178238f-f013-4f9a-83e1-d38c42eb1c98@kernel.org>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.56.2-10build1 
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hi Matt,

On Fri, 2026-12-04 at 13:12 +0100, Matthieu Baerts wrote:
> Hi Geliang,
> 
> On 04/12/2026 11:55, Geliang Tang wrote:
> 
> > Thank you very much for helping me send this v7.
> 
> You're welcome!
> 
> > On Thu, 2026-12-03 at 18:50 +0000, sashiko-bot@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 3 potential
> > > issues to consider:
> > > - [Medium] mptcp: mptcp_inq_hint() omits pending FIN byte on fallback
> > >   sockets
> > > - [Medium] mptcp: race in mptcp_inq_hint() counts spurious FIN on
> > >   fallback RST
> > > - [Low] mptcp: mptcp_inq_hint() omits TCP_CLOSE check for rcv_data_fin
> > > --
> > 
> > I plan to address all three points by replacing the open-coded check in
> > mptcp_inq_hint() with a new helper:
> > 
> >         static bool mptcp_pending_eof(const struct sock *sk, u64 *seq)
> >         {
> >                 const struct mptcp_sock *msk = mptcp_sk(sk);
> > 
> >                 if (!mptcp_pending_data_fin(sk, seq))
> >                         return false;
> > 
> >                 return !__mptcp_check_fallback(msk) ||
> >                        (msk->first && sock_flag(msk->first, SOCK_DONE));
> >         }
> > 
> > and calling it from mptcp_inq_hint():
> > 
> >         if (sock_flag(sk, SOCK_DONE) || mptcp_pending_eof(sk, NULL))
> >                 hint_val += 1;
> > 
> > Also, the mptcp_rcv_data_fin_in_seq helper can be deleted.
> 
> Good idea, thank you: the DATA_FIN is then counted in the conditions
> where mptcp_check_data_fin() will set SOCK_DONE. That fixes the three
> points, and the series gets shorter!
> 
> Some small details:
> 
> - mptcp_pending_data_fin() takes a non-const 'sk': it needs to be
>   constified, with its 'msk', otherwise the compiler will complain.
> 
> - The 'seq' parameter can be dropped: it is always NULL, no?

I'll keep this 'seq' parameter since it will be used in subsequent patches.

> 
> - (Optional) The fallback condition duplicates the one from
>   mptcp_check_data_fin(): a small helper used by both would keep them in
>   sync? (I didn't check in details)
> 
> Also, it might be good to add a short note in the commit (under '---')
> for the 3 notes from Clashiko (or improving the commit message?)
> 
> > If you think this is okay, I'll send a v8.
> 
> Yes please, but I think it is always best to wait for Clashiko review
> before sending a new version:
> 
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org
> 
> Also, if there are no complain about the 2 first patches, I could
> already apply them. (But if you are ready before I applied then, feel

There have been no complaints about the first 5 patches for Clashiko. So patches
1, 2, 4, and 5 can all be applied if you want.

> free to send them in a v8)

I'll wait until they are applied before sending a v8.

Thanks,
-Geliang

> 
> One last point, if you want to easily take over, you can launch these
> commands:
> 
>   $ git switch t/upstream && git pull     # or export or for-review
>   $ b4 prep -n mptcp-fixes-for-SIOCINQ \
>        -F 20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org
> 
> Cheers,
> Matt
