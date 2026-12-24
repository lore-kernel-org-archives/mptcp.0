Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114738;
	b=r5HTWaDgH+at0TiSJw4Zn4xfXunTkxmlnhu2YU8giOobAmVLv6HNMP+h6J+FLCX4V562
	 so2MPzwVOFOseMx6PGvVy/SiCQo0rvbJMwe0sN8uBhnbVJ1RDjJ53QEXrcYV4wBDacoBM
	 Cu/jNVxSB1eE+VYCmvM+2rBj7gG+N9V6+haTRum/j3LVcgmhmbfM1jfjiF6+U104owaRc
	 Gr28tYTm5EV9vh0DDINAgnJ+YXwPb67Hx4xNW/T/KdG940JyAcUcSWUzO5pVoWryYJqnE
	 EuEimiO8PnFYjUSkrYtiFdeStT83uJn5qzngZX4u6Tfe7ZNzyq3YUYvG8lmVDa9ILiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114738;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=q2EUHXTP7lxcwv3ax816CIs5uvt/sc+AcWGBRYnxOro=;
	b=Pin4LflCokL3ltvTvNmMOe26/2M1DpCDyqOg3fHPx/zjVI/c8E6hAuveUx3IGBgd0nKo
	 r/ubIq7DRlKgqEmxsamhjnxrJJMtzZgv4OtKCFzroHufJak4SIoLTvNQ8VVpxaKX20O8s
	 +MRO3t9/8EEemrsxIR09/Q1anQnCAfJ7cNuMPMBZsWfGdyj9q5W8GGA0FemxYlkSlaMzs
	 ipI4ABTOk1aW5ZmVE2nEgaSk1otq9J9ZYOh5jEQfxDpb7YDZ/yhG++1VMsPjZ4WhjQb8r
	 VpZ3jZldrrbm3S7hL1S8g4KIfvyFRebUYkJwFOIo8I2q5C9Cyu3OA8fLvOVK73VPy2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pbaU5KMH;
	arc=none smtp.remote-ip=203.205.221.239
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A559A606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 12:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A559A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pbaU5KMH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798114729; bh=q2EUHXTP7lxcwv3ax816CIs5uvt/sc+AcWGBRYnxOro=;
	h=From:To:Cc:Subject:In-Reply-To:References;
	b=pbaU5KMHG6klfrnc9tCKYt6nZgVI0xMX5sTLLcTo+IK+biM1XKXkGoJP25AEMP6jU
	 TVIs9eScNznMQa5PUtkpqL8BTGlaIS4gKHMQpuKBV8uFTwAPcRru9trGOi+n1MwFc8
	 4XK5Dh4T5rISSB10ZoZWm3pQw3G5zLtyAWpWbdNM=
Received: from [127.0.0.1] ([111.55.9.132])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 4AEB0C94; Thu, 24 Dec 2026 20:18:46 +0800
X-QQ-mid: xmsmtpt1798114726t9ivrla5l
Message-ID: <tencent_93B6ACF802DEFE8F38F9C90209FD4B207D05@qq.com>
X-QQ-XMAILINFO: NbFUaWOoegP3e7c6EZD+tGK5xsjIHGQazhU4H9pOFhqMXll7EtHHjjswogAs6V
	 d5uLG99lmM7TLisNyX61Du4vwmdVu0z6A9ylD+eRz2yN6GiOUAxwVVRvQvY+/MpF3JZCDduQbNhx
	 euU6oSVP9oTnA9CRo5YbRuCJuLZNXlI96poHVITirPpdZGwxt7CDftjGrAuQC6GdvmKMyxeorTIQ
	 M82hN3T1FGbat09zKeL1/pIwyKkfs/TyUEUC7NoxEz/iCHpqk9oh2I1H2Mm8YpOks25K2RRZyLdL
	 /PUYkGutpDMeqtDG2fGqdQBKvh2LEntJArpiMC6HWQcG3F1VQ6vcgWzkLPw/vyuAU6C0ECAowWqS
	 rsKzV+htFJEIDUhze5eIwfTXbciGNpX338BGCp5ddHP1TIvEB5Llad36ZUVhbDJwZxzgPgyVxTCL
	 xxmNvejU/FzQYczkgz2UluRY31DEghNWxM2fFInnu+Ho4BG360VZ/SGgqE5F537ShjuVlALqJ8b5
	 5AqK05xTBcM8x89vUud4jDdXeAZRVOJT8c6DmHCrvDaa5sv4qL91c6rBZZm+AOAMcCXn9fuW7NgC
	 u8fsMb6FxlbDars1IZp+cpZ4eU/ePrLXmo9Nj0TWulTnpD0ndCcj9W4ojWlKRIydwroThPGdqnEE
	 tLBFd90ljKF6BBM1BJeUjT5cfmAz3+PEGsfCsdyinkTqKAaPQUIoGwaU/GuWS/AF5Hn2fV4qq00w
	 03kDl8CtRFXOzNnce5q9Rns13IR2F8hQtJC+b+Tdf0ieMLuEjhl3vNrjSR7AUblKzrhK006S/JJ3
	 xhZWZXDX8js+OfTJgflQBy7YMFjwBIfp9sfPlZO9hbh4AodABZtsJY8FHW8h/b/vvYhUotO81dNB
	 /BR7Gl0Bi+EbUpsCPBdginId2ipPE4c0+C7MOfiSXiRMBzd8JrpaZxjYe0PJPMtS188h7RrKIMoY
	 po2ELCY4nNbpkQLWp+Or1PcNuLafpb+f8pAG3ytB9R/TSOxHradi4pYTxV1LBOZz4/9hHbbeKKQH
	 aF8iSdcGHD9qIg/YFKuXwVkbA0N3M7xH7SFuGLAEP8ht8o7Aa4esKt6TwUWJm8GCfjuL4do1ocTe
	 9oIX1C02+mp8I69Ms=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Hang Nan <2122295973@qq.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev, netdev@vger.kernel.org,
 Mat Martineau <martineau@kernel.org>
Subject: Re: [PATCH net v6 0/4] mptcp: token hash ordering, token 0 and
 recycled sockets
In-Reply-To: <cb746273-a7e9-4b73-be62-4b699df7b570@kernel.org>
References: <cb746273-a7e9-4b73-be62-4b699df7b570@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Matt,

> see the In-Reply-To pointing to a different Message-ID than the
> cover-letter ... (You might need to use another email address.)

Confirmed, and thanks for spotting it.  The ids git-send-email generated
for v6 (<20261223164811.81548-N-2122295973@qq.com>) are not in the lore
archive at all, so the outgoing server rewrites Message-ID on the way
out.  I won't send the series again through that setup: the next one
goes out from Gmail (or from a send-as alias that keeps this address),
and I will check the In-Reply-To on lore before calling it sent.

> While at all, someone else sent the same patch as your patch 1/4

Yes, I saw Yang Wang's v2.  It converts the same two
refcount_inc_not_zero() sites, but does not have the part that drops a
socket that is no longer on the token chain after the reference is taken.

> Exceptionally, and because I didn't get any news from you for more than
> a month, I imported your remaining patches from v5 on my side. I already
> worked on a new version (keeping you as author for these 2 patches), and
> I have a different fix for the new patch you added (taking into account
> a gap on weakly ordered CPUs). Is it fine if I continue like that?

Yes, please continue, and keeping me as author is fine.  I will stay out
of the way and only review or answer questions.  Sorry again for the
silence.

> (Also, I think your 4/4 is wrong: the token 0 check is now in
> mptcp_token_exists(), not in mptcp_token_get_sock() as in the v5.)

You are right.  My v6 4/4 kept the v5 placement, while the lookup that
can reach the half-initialised msk now goes through mptcp_token_exists(),
so the check belongs there.  Your version is the one to take.

Cheers,
Hang

