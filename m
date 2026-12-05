Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796510061;
	b=fje5BmcMAOiGwqT5w+WchfeZe4inlCovWvXheMgzApf6LaFnAb8rEGvsl6GedcdyeFIe
	 35asEQZgejGxGXag0bKxEN/vG8iOw41ew6/ddJmztg70UbBUM8ybyzW3BpNmB6+SS71Q1
	 mHwr+cUi5VppNwTRJGbP1+ZdX05m9+xvGCwJTAgp077MZqdWlft/TKkEmLYD6QRDdhCcz
	 uzHdrFoR7fXFqUbOE7bOXXx0jIl4WBbxr1ALhi2uNhMKygYy4jkbxu+RKJdsDezxG09RY
	 i/kA2hwf90gi+zz92impIEYSZAxaGGdcMRv2aSm+wGwxQGP3RsOOgjh7dXFk4mZzARg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510061;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:User-Agent:MIME-Version:
	 Content-Transfer-Encoding;
	bh=696k1zLSTImUQue2VvDJ8R0OicbI3Q9G2fcX5lkV+fE=;
	b=TTCj2FIYJiWKwgAuWM2NXy7KWDEWaVjXlqjexxks/6Ch422HSdB6bkKMbzNOSvUaOaSW
	 bvqvgRYBdgFXjMP8qLIQVnX8kCGU93rQ31R2Bwmxxrv1gkHbEuYMp80WvMwB/7N8+3Loi
	 U1M/ljgwpa4/ZwOyisPOcQISy2vFkZeasrcJ7ktIEixPVPUmBye47tprAU7fMtKrhVvZv
	 BkWS92qCXM/dP9I9XTuEA6PNh2rI7VvBzIfRB7GPoyrHfG7s0QsKh3W/ltoftvAoR8n2g
	 UJ3TC1Ce31bjymHVgXprYZX7vYK6XQM+G4XChbB5u1pBfhC2AS4SsL5CqpVIiHBo68g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omurlkFv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34CB6606A31F;
	Sat,  5 Dec 2026 22:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omurlkFv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 080801F00936;
	Sat,  5 Dec 2026 22:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796510060;
	bh=696k1zLSTImUQue2VvDJ8R0OicbI3Q9G2fcX5lkV+fE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=omurlkFvhYGdT3/QIP+iDIXsxBeyS/gonaL+RpCH5qHjz5nvl4TBhajzKi2bFoim7
	 3aJ5+xSwyrwoHgSUEuUXT6Q+Ql5tTu2yVW5M3JRJQ5Ryw/w82hq+BM2/zUFgbo1oQM
	 0yFypoAMSEyvLMZXLUXqRSGIJXPEcqLIOTG4SiHnv8YvIOd8u/+VeqZakWS1zbkDGo
	 cjHwWtyUrcYx3zKp394gzWBXcKmkJDgmivBQMOmcV5wjnnV3E72k6B6d2Muz1eBTTQ
	 U7ci4stX2kSPu6wLwEzFPiKESWFu6iSDbIYDgdA1E7bZETpQwmjosDU/jSVYVCm41l
	 3jvkyKI6mABZg==
Message-ID: <5f81354d111a3c3dd5522afdbd674e6284dcb119.camel@kernel.org>
Subject: Re: [PATCH mptcp-net] mptcp: check app-limited status on subflow
 sends
From: Geliang Tang <geliang@kernel.org>
To: Matthieu Baerts <matttbe@kernel.org>, Lin Lei <llleigoing@gmail.com>
Cc: gang.yan@linux.dev, MPTCP Linux <mptcp@lists.linux.dev>, 
	sashiko-reviews@lists.linux.dev
Date: Sun, 06 Dec 2026 06:34:16 +0800
In-Reply-To: <39ac2d63-215f-4fcf-a62f-6af73e4f0543@kernel.org>
References: <20261204020611.3657002-1-llleigoing@gmail.com>
	 <a4fd047804d037db1e66bd4c3931e7e5f73db453@linux.dev>
	 <20261204104336.3774965-1-llleigoing@gmail.com>
	 <e9f1a43d-f00a-4a79-aa11-b8e5a2a9567e@kernel.org>
	 <39ac2d63-215f-4fcf-a62f-6af73e4f0543@kernel.org>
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

Hi Lin,

On Fri, 2026-12-04 at 18:55 +0100, Matthieu Baerts wrote:
> Hi Lin, Gang, Geliang,
> 
> On 04/12/2026 12:12, Matthieu Baerts wrote:
> > Hi Lin, Gang, Geliang,
> > 
> > On 04/12/2026 11:43, Lin Lei wrote:
> > > Hi Gang,
> > > 
> > > On Fri, 04 Dec 2026 09:08:29 +0000, gang.yan@linux.dev wrote:
> > > > It seems to address the same issue like a recent patch from Geliang [1]. Right?
> > > > 
> > > > If so, could you plase test your scenario based on Geliang's patch, share your
> > > > test results on that thread, and add your Tested-by tag if it works for you.
> > > 
> > > Yes, it is the same issue, sorry I missed Geliang's patch!
> > > 
> > > I tested Geliang's patch [1] with our MPTCP + BBR scenario (as well as
> > > the rwnd-limited bulk case Sashiko pointed out on mine) and it works
> > > well.

Thanks for your patch and your test. I'll add your "Co-developed-by" and
"Tested-by" tags in my patch.

-Geliang

> > 
> > Sashiko also has a few comments about that one.
> 
> I will try to address them in a new version in my huge fixes' series.
> 
> Cheers,
> Matt
