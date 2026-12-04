Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381020;
	b=YX/J0nPSopVUvhClxF/cRts7jZa9ACKm+i2wEDuACc3XOlboRZpbcci8K75eARPiJCmb
	 dj1Ls/yL48d/9G+ejRoH0Axust4jKbTH2jolKrqyselW9TLnwlgBblgAFxMlC7x6j0Gig
	 QhkrWwxA3Y0Qmj5VngGk3n+Se0akhIVWXRTs4nDH8ehUYUVqlSxI4Xy8PXs0AML/HqH0e
	 f021MpODclo+KRi/QxkzPBkpzqb3gM695x4J7z4culVm3xay0LeyJSGn2QWg6NugbweUK
	 Va6sbPN6eqBlVZ3YGlveLqaIjSLgfFSlBDkf2utFHFq2h15ObM10noyuZz60vjKYsxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pi3dpP9/2DeK7DrtZ98w4sqabJao3oLaewrb9n4rki4=;
	b=gjXagM0vBtJ88BqHn1ZJkVuYlfWxc8bbAM8iSZxGvtHcZSAESpHBCw1HxU6HrLxxb/Ek
	 cBZSB/NmWeD6InxSD9PJPHNjKtYsgF8BZ7yF8Qbvli5LDImMuZtcWoIZl7RogAq1JR8Bj
	 SKI2WAxYoMT3Jqv4ecKgS877DwOImqkbQPaCPy3c3mhpnhq1gT3trrjoEkOZfgsSblV+d
	 U+lIxG/K98/rpJ8hBFMv6qMc8KinUTJ1v24wwN0vslDtm6LWmBPIojjW3Jo/z/Z1edWYB
	 H7qw+DbMTAc7JOsFAHPRihspdgJ8T0ErFFwteHzAQ8ZmUnySVibPl1b6FyLGFSraXqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DTuV/omB";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40449606A32F
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 10:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40449606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTuV/omB
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso357196a91.2
        for <mptcp@lists.linux.dev>; Fri, 04 Dec 2026 02:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381019; x=1796985819; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pi3dpP9/2DeK7DrtZ98w4sqabJao3oLaewrb9n4rki4=;
        b=DTuV/omBHOcMCarSZ5cfM9GC1ZzgBMe/XPicxgcWMS3667rOw9JYVahs40NBkCUbup
         zvgoqgXDZWUlxZh+gORDe4feHmbwKkAgXhCJh/OlVeH+cagN0vAxdbh9Tn3Q05v7YmSd
         y6bmmIn1UAravwuMU+QFu0oUr2j4cOGjMpwHVFoWKaRaCaJAomEwAHP9lmVW2Y5ErQaP
         tLozXNxI1HQboqlQkkdqEnTVA8jqHOKKqXKh43tgMfwuHajSanrkLzvs8sbCgcuZgSM6
         FZlHhBiua7NFpautJAWx67LtLTtJdyjYyxdlpJosk/TVticnUZlqS4fxolSJQheoWaq8
         +weQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381019; x=1796985819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pi3dpP9/2DeK7DrtZ98w4sqabJao3oLaewrb9n4rki4=;
        b=ZlM/Ut7XIniPvonjJ6TrO6DRZc4+py/aEw/gE47V8kiyM4WOJa58gYVyXN9Jm10lSr
         aY70tCI8oi7bJkgG88lIPnnnifxVNULZkXfRUfBIrI25Cpj1Miwn3a+egwxQruP8XHvJ
         WHZejMw3bKlJ8BWrkUrgkNXlYvlDbgRP3t1TXxTwmgefojje7O+OKn2AWlWkbdDBREnK
         nYeJIsJW1lFhcgm9opwHk7ku7WUoMACAH/sLGV8FtqX2+rHZDnl1NHOrihJULFk0LRdd
         B9ttLIPdnc60niDz2Kzei7cwF9UGQSVIfhdMRZxumRW39XbOESVO4abjwi5xql38J2cK
         I3UQ==
X-Forwarded-Encrypted: i=1; AL+hErGXLF/4+z1/bjy227rLLgeoinkmF/nqdPOhZgo8TgsrJlNp1H6THxrw9LddMNLLy+exzDaBcw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/5b31znAWt4YUjgHTwCwlBmUAOPX2bDIb5Goit6p2PXnZCKn9y
	lkwlRICgi6vkUIY+bXmKg02WaSBw6nXwgqv598SMqcIn0oKHDG44GwcOuNApu9IMkBE=
X-Gm-Gg: AZFdTZfOuIS/gcjim2biY1MPk49syZP7JJw1CTCJsTwhiVY8DkgABM6w3/aM8jh12o+
	O+p6N1QYg6BlELkoEM4x18oRXKHBmD6bW9AS63eqVh5XvR2Ea1LJxF4OXXTPp71xegF0iI7RGhs
	6aV5qRqXpLa3gb3Sd3O6r1+IcYkCYxpwpMjT8a4GQtI3wxrdQlMMLqMs5H0nh4mYRluPdiiMbgf
	ZEzF8mA9A5Q7oiCSDq8U2r5AE9lfk6Y7iHPnxW+ejo76CdYbvo/KvVTUiyJFQ2MM33eyuimeMGy
	kY+8Kr/IppxsJYXU1pLpskC00FoNxebBr+xdAxEgq0NjyvsC5BEel5gKQEQyOIDw0TtMGp21l0p
	Lwa7UbirzSwyOIP3aJw47OoM3xkH2MhSFKIJMEZLm+j6OzhSPaabkqhbVHFYQt/naS0j8ehanOR
	KEHD/rusdOy3QI3TPXEJOxndN5H02iVs3COgekHwYxF4xr7qF17wnKJa9C7Fa6JZqWxar7ntRwZ
	uMTIkGOwKxuvSLjw8AeBSIRnqHCIAVzCErBWj6IfBcRtsrLMmVUDuDTKwPUPzh92rZzZU7jOJVj
	B1AcVFZMZ+46FBCR+s8xlRs=
X-Received: by 2002:a17:90b:590f:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b5e06846a0mr1336923a91.39.1796381019395;
        Fri, 04 Dec 2026 02:43:39 -0800 (PST)
Received: from localhost ([69.63.205.27])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237b8355sm1084194a12.18.2026.12.04.02.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:39 -0800 (PST)
From: Lin Lei <llleigoing@gmail.com>
To: gang.yan@linux.dev
Cc: Geliang Tang <geliang@kernel.org>,
	MPTCP Linux <mptcp@lists.linux.dev>,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH mptcp-net] mptcp: check app-limited status on subflow sends
Date: Fri,  4 Dec 2026 10:43:36 +0000
Message-ID: <20261204104336.3774965-1-llleigoing@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a4fd047804d037db1e66bd4c3931e7e5f73db453@linux.dev>
References: <20261204020611.3657002-1-llleigoing@gmail.com> <a4fd047804d037db1e66bd4c3931e7e5f73db453@linux.dev>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Gang,

On Fri, 04 Dec 2026 09:08:29 +0000, gang.yan@linux.dev wrote:
> It seems to address the same issue like a recent patch from Geliang [1]. Right?
>
> If so, could you plase test your scenario based on Geliang's patch, share your
> test results on that thread, and add your Tested-by tag if it works for you.

Yes, it is the same issue, sorry I missed Geliang's patch!

I tested Geliang's patch [1] with our MPTCP + BBR scenario (as well as
the rwnd-limited bulk case Sashiko pointed out on mine) and it works
well. Please mark my patch as Superseded.

[1] https://lore.kernel.org/mptcp/4fc318fc6b3764ff8ff0547f7a9d69ff707fa3b1.1796308130.git.geliang@kernel.org/

Thanks,
Lin
